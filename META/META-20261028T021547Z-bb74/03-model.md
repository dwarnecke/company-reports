# META — Model

**Valuation date:** October 27, 2026.  
**Forecast periods:** P1–P10 end October 27, 2027 through October 27, 2036.  
**Units:** USD billions except percentages, discount factors and per-share values.  
**Labels:** **[S]** sourced fact, **[D]** derived calculation, **[J]** judgment.

## Result

The probability-weighted scenario value is **$356.30 per share [D]**. This is not a statistical expected value.

A material contradiction with the Weigh-stage economics emerged: the required owner-cash bridge and Meta’s infrastructure commitments make P1 owner cash substantially more negative than the preliminary Weigh ranges in every continuing outcome. The outcomes and their probabilities remain unchanged as required.

| ID | Outcome | P1 owner-cash margin | Unfloored value | Reported value |
|---|---|---:|---:|---:|
| O1 | Core Flywheel | -11.9% | $601.00 | $601.00 |
| O2 | Agent Interface | -17.9% | $573.91 | $573.91 |
| O3 | Compute Overbuild | -26.2% | -$104.71 | **$0.00** |
| O4 | Attention Migration | -15.2% | $9.63 | $9.63 |
| O5 | Regulatory Fragmentation | -17.9% | $54.51 | $54.51 |
| O6 | Funding Reset | -32.6% | -$73.46 | **$0.00** |

The calculation workbook is [model_calc.ps1](C:/Users/Dylan/AppData/Local/Temp/claude/C--Users-Dylan-projects-agent-targets/88a136bc-2e9e-444b-bb74-7be4b69f0a1c/scratchpad/head/runs/META-20261028T021547Z-bb74/model_calc.ps1), SHA-256 `16F4F9E7424E29C54A882CB166EBDF00B80367EB5D6D186DE2636282DD9CBD54`.

The PowerShell decimal control tests reproduced:

```text
1.10^2 = 1.21
0.42 + 0.17 + 0.21 + 0.09 + 0.10 + 0.01 = 1.00
```

No market quote, price target, analyst estimate, consensus forecast, or reverse DCF entered the model.

## Primary evidence and starting point

Sources were retrieved October 27, 2026 through 21:45 CDT.

- Meta’s [Q3 2026 Form 10-Q](https://www.sec.gov/Archives/edgar/data/1326801/000162828026066773/meta-20260930.htm), cover page; pp. 6–10 financial statements; Notes 3, 6, 8–12; MD&A “Liquidity and Capital Resources”; and risk factors. It reports Q3 revenue of $64.601bn, 9M revenue of $181.712bn, $253.222bn net PP&E, $84bn note principal, $82.449bn liquid cash and securities, and $454.52bn of noncancelable commitments.
- Meta’s [Q3 results and CFO outlook](https://www.sec.gov/Archives/edgar/data/1326801/000162828026066700/meta-09302026xexhibit991.htm), “Third Quarter 2026 Financial Highlights” and “CFO Outlook Commentary”: Q4 revenue guidance of $73–76bn, FY2026 capex of $135–145bn, Q4 tax of 15–17%, continued aggressive investment, and “strong overall revenue growth throughout 2027.”
- Meta’s [Q2 2026 Form 10-Q](https://www.sec.gov/Archives/edgar/data/1326801/000162828026050705/meta-20260630.htm), cash-flow statement and Note 6. Subtracting 6M D&A of $12.355bn from 9M D&A of $19.509bn gives Q3 D&A of $7.154bn and a $28.616bn annualized run rate [D].
- Meta’s 2021–2025 Forms 10-K: [2025](https://www.sec.gov/Archives/edgar/data/1326801/000162828026003942/meta-20251231.htm), [2024](https://www.sec.gov/Archives/edgar/data/1326801/000132680125000017/meta-20241231.htm), [2023](https://www.sec.gov/Archives/edgar/data/1326801/000132680124000012/meta-20231231.htm), [2022](https://www.sec.gov/Archives/edgar/data/1326801/000132680123000013/meta-20221231.htm), and [2021](https://www.sec.gov/Archives/edgar/data/1326801/000132680122000018/fb-20211231.htm), Part II Item 8 and segment notes.
- The Q3 10-Q, Note 10, states that $12.7bn of the multistate settlement is payable over ten years and that $5.3bn remained contingent at September 30.
- New Mexico First Judicial District Court, [October 21, 2026 findings and judgment](https://nmcourts.gov/wp-content/uploads/2026/10/Findings-and-Conclusions-21-Oct-26-D101CV202100132.pdf), pp. 17–20. Outcome-specific cash assumptions reflect the appeal uncertainty.
- Meta’s official [Business Agent](https://about.fb.com/news/2026/06/meta-business-agent/), [Meta One](https://about.fb.com/news/2026/09/introducing-meta-one-subscription-service-more-features-ai/), and [Muse](https://about.fb.com/news/2026/09/introducing-muse-personal-ai-agent) announcements provide the product evidence behind O2, but no contractual revenue amount.
- Meta’s Q3 filing reports that messaging has historically been monetized only to a limited extent and may not generate meaningful profit; this prevents an outcome-dependent agent advantage from supporting terminal returns above the hurdle.

## Period-one construction

P1 contains only cash flows after the valuation date:

```text
P1 revenue
= (65 / 92 × Q4 2026 revenue)
+ (300 / 365 × FY2027 outcome revenue)
```

The Q4 midpoint contributes $52.636bn. Cash generated or spent from October 1–27, 2026 is excluded from P1. Because no October 27 balance sheet exists, research’s September 30 excess-assets amount is retained as a valuation-date proxy and implicitly absorbs that 27-day gap [J]. The missing Q4 filing prevents a sourced reconciliation of that gap.

| ID | FY2027 revenue [J] | Remaining Q4 | 300/365 of FY2027 | P1 revenue [D] |
|---|---:|---:|---:|---:|
| O1 | 335.00 | 52.64 | 275.34 | 327.98 |
| O2 | 347.00 | 52.64 | 285.21 | 337.84 |
| O3 | 323.00 | 52.64 | 265.48 | 318.12 |
| O4 | 301.00 | 52.64 | 247.40 | 300.03 |
| O5 | 306.00 | 52.64 | 251.51 | 304.14 |
| O6 | 313.00 | 52.64 | 257.22 | 309.90 |

The guidance operating margin is derived from the Q4 revenue midpoint and full-year expense midpoint:

```text
Q4 implied expense = 177.000 - 127.077 = 49.923
Q4 implied operating margin = (74.500 - 49.923) / 74.500 = 32.989%
```

The latest-quarter margin excludes the $9.89bn multistate charge:

```text
Q3 ex-charge margin = (12.988 + 9.890) / 64.601 = 35.414%
```

### Required P1 comparison

| ID | Line | Outcome | Guidance | Q3 annualized/run rate | P1 target or signed commitment |
|---|---|---:|---:|---:|---|
| O1 | Revenue | 327.98 | 298.00 annualized Q4 midpoint | 258.40 | Strong 2027 growth; no numeric target |
|  | Operating margin | 34.0% | 32.99% implied | 35.41% ex charge | None |
|  | Capex | 155.00 | 140.00 FY2026 midpoint | 139.64 | Aggressive 2027 investment; $121.41bn commitments due during 2027, not all capex |
|  | D&A | 30.48 | None | 28.62 | None |
|  | Tax | 16.0% | 16.0% | 17.0% ex charge | None beyond Q4 |
| O2 | Revenue | 337.84 | 298.00 | 258.40 | Strong growth; no agent-revenue contract disclosed |
|  | Operating margin | 30.0% | 32.99% | 35.41% | None |
|  | Capex | 165.00 | 140.00 | 139.64 | Aggressive investment and commitments |
|  | D&A | 31.08 | None | 28.62 | None |
|  | Tax | 16.0% | 16.0% | 17.0% | None |
| O3 | Revenue | 318.12 | 298.00 | 258.40 | Strong growth, no numeric target |
|  | Operating margin | 29.0% | 32.99% | 35.41% | None |
|  | Capex | 180.00 | 140.00 | 139.64 | Aggressive investment and commitments |
|  | D&A | 31.98 | None | 28.62 | None |
|  | Tax | 16.0% | 16.0% | 17.0% | None |
| O4 | Revenue | 300.03 | 298.00 | 258.40 | Strong-growth statement fades during 2027 |
|  | Operating margin | 30.0% | 32.99% | 35.41% | None |
|  | Capex | 145.00 | 140.00 | 139.64 | Existing commitments impede an immediate cut |
|  | D&A | 29.88 | None | 28.62 | None |
|  | Tax | 16.0% | 16.0% | 17.0% | None |
| O5 | Revenue | 304.14 | 298.00 | 258.40 | No regulatory outcome is in guidance |
|  | Operating margin | 29.0% | 32.99% | 35.41% | None |
|  | Capex | 150.00 | 140.00 | 139.64 | Existing commitments |
|  | D&A | 30.18 | None | 28.62 | None |
|  | Tax | 17.0% | 16.0% | 17.0% | None |
| O6 | Revenue | 309.90 | 298.00 | 258.40 | No funding-reset target |
|  | Operating margin | 25.0% | 32.99% | 35.41% | None |
|  | Capex | 175.00 | 140.00 | 139.64 | Commitments continue before reset |
|  | D&A | 31.68 | None | 28.62 | None |
|  | Tax | 16.0% | 16.0% | 17.0% | None |

P1 revenue exceeds the Q3 run rate by 16.1%–30.7% because Q4 guidance itself is 15.3% above Q3 and P1 includes ten months of the subsequently guided strong-growth year. P1 capex exceeds FY2026 guidance because that guidance is not a P1 or 2027 guide and the filing discloses $121.41bn of commitments due in 2027. O2–O6 margins are more than 10% below the Q3 ex-charge run rate because their causal mechanisms require agent investment, underutilized compute, attention loss, regulatory duplication or funding pressure. O3 and O6 D&A exceed the Q3 run rate by 11.8% and 10.7%, respectively, due to their capex paths.

## Common mechanics and assumption register

Advertising revenue is calculated from its drivers:

```text
Ads(t) = Ads(t-1)
        × (1 + DAP growth)
        × (1 + monetizable impressions per DAP growth)
        × (1 + price per ad growth)
```

The P1 price component is the residual that reconciles the explicitly timed P1 revenue. “Time” in the partition tests is conservatively set equal to impressions-per-DAP growth, effectively holding ad load constant for that test [J].

The owner-cash bridge, shown in every schedule, is:

```text
normalized net income attributable to common
+ D&A
- capex
- working-capital investment
- strategic/other identified reinvestment
- identified legal cash payments
```

SBC remains an operating expense and is not added back.

| Assumption | Definition and values | Outcomes | Evidence and uncertainty |
|---|---|---|---|
| Hurdle | `r = 9.19%` | All | Research-stage Treasury plus implied ERP [S/D] |
| Shares | 2.577241253bn, fixed | All | 2.214472367bn Class A + 0.341768886bn Class B at October 16 + 21m current dilutive shares [D]. Q3 10-Q cover and Note 3 |
| Excess assets | $62.449bn | All | Research’s $82.449bn liquid assets less $20bn minimum operating balance [D/J] |
| Interest | $3.9bn annually | All continuing paths | Q3 interest expense of $0.977bn annualized; excess-asset income removed [D] |
| Debt | $84bn, refinanced with zero net borrowing | All | Q3 10-Q Note 9 [S] |
| Starting PP&E | $253.222bn | All | September 30 balance sheet and Note 6 [S] |
| D&A | `0.85 × prior D&A + 0.06 × current capex` | All | Anchored to $24.920bn TTM and $28.616bn Q3 run rate [J] |
| Starting NWC | $5bn normalized | All | Judgment excluding unusual legal and capex accruals; material uncertainty [J] |
| Other operating capital | $18.824bn initially | All | $26.576bn lease ROU assets + $23.421bn goodwill − $31.173bn lease liabilities [D] |
| Working capital | 0.5% of revenue change; 0.3% in O4 | O1–O6 | Historical ratios ranged from a cash source to 0.9% investment; normalized judgment [J] |
| Strategic reinvestment | 1% revenue O1; 2% O2; 2.5% O3; 0.5% O4; 0.8% O5; 3% O6 | As stated | TTM identified other reinvestment was $7.824bn, 3.24% of revenue [D/J] |
| Legal cash | $1.27bn annually plus $5bn in P3 for O1–O4; $1.859bn annually plus $25bn P2 in O5; $10bn/$35bn in O6 | As stated | $12.7bn fixed ten-year settlement [S]; judgment resolution and timing [J] |
| Tax | 16% O1–O4/O6; O5 17% P1 then 18% | As stated | Q4 guidance 15–17%; O5 reflects geographic fragmentation [S/J] |
| SBC | 8.0%–12.0% of revenue, expensed | All | Historical 10.15%–11.15%; Q3 10-Q Note 11 [S/J] |
| Terminal growth | 3% O1/O2; 2.5% O3; 2% O4/O5 | As stated | Nominal mature-growth judgments; P10 growth is within two points [J] |
| Financing | Negative owner cash is funded by owners at `r`, without new shares | All | Required policy assumption; contradicts Meta’s disclosed possibility of future debt/equity financing |
| Minimum cash | $20bn constant | All | Research judgment based on scale and historical balances [J] |

Because owner cash is an equity cash flow after interest, debt is counted through interest expense and refinancing capacity. Subtracting $84bn again would count the same financing claim twice. Excess assets earn no modeled income and are added once.

## O1 — Core Flywheel

Ads continue to compound through engagement, impressions and pricing. Margins recover as current infrastructure becomes productive. P10 owner-cash margin is 21.9%.

### Forecast and DCF

| P | End | DAP | I/DAP | Price | Ads | Direct | RL | Revenue | Op margin | Op income | Tax | Net income | D&A | Capex | WC | Other | Legal | Owner cash | OC margin | SBC | DF | PV cash |
|---:|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2027-10-27 | 2.5% | 10.0% | 19.4% | 317.03 | 7.16 | 3.79 | 327.98 | 34.0% | 111.51 | 16% | 90.39 | 30.48 | 155.00 | 0.43 | 3.28 | 1.27 | -39.11 | -11.9% | 34.44 | 1.09 | -35.81 |
| 2 | 2028-10-27 | 1.8% | 7.0% | 8.0% | 372.96 | 9.31 | 4.47 | 386.73 | 36.0% | 139.22 | 16% | 113.67 | 36.11 | 170.00 | 0.29 | 3.87 | 1.27 | -25.65 | -6.6% | 39.45 | 1.19 | -21.51 |
| 3 | 2029-10-27 | 1.5% | 6.0% | 7.0% | 429.35 | 11.63 | 5.14 | 446.13 | 37.5% | 167.30 | 16% | 137.25 | 41.19 | 175.00 | 0.30 | 4.46 | 6.27 | -7.58 | -1.7% | 43.72 | 1.30 | -5.82 |
| 4 | 2030-10-27 | 1.2% | 5.0% | 6.0% | 483.60 | 13.96 | 5.76 | 503.32 | 39.0% | 196.29 | 16% | 161.61 | 45.51 | 175.00 | 0.29 | 5.03 | 1.27 | 25.54 | 5.1% | 47.31 | 1.42 | 17.97 |
| 5 | 2031-10-27 | 1.0% | 4.0% | 5.0% | 533.37 | 16.05 | 6.33 | 555.76 | 40.0% | 222.30 | 16% | 183.46 | 48.89 | 170.00 | 0.26 | 5.56 | 1.27 | 55.26 | 9.9% | 50.02 | 1.55 | 35.60 |
| 6 | 2032-10-27 | 0.8% | 3.5% | 4.5% | 581.50 | 17.98 | 6.84 | 606.32 | 40.5% | 245.56 | 16% | 202.99 | 51.45 | 165.00 | 0.25 | 6.06 | 1.27 | 81.86 | 13.5% | 52.75 | 1.69 | 48.30 |
| 7 | 2033-10-27 | 0.7% | 3.0% | 4.0% | 627.26 | 19.78 | 7.25 | 654.29 | 40.5% | 264.99 | 16% | 219.31 | 53.04 | 155.00 | 0.24 | 6.54 | 1.27 | 109.30 | 16.7% | 55.61 | 1.85 | 59.06 |
| 8 | 2034-10-27 | 0.6% | 2.5% | 3.5% | 669.44 | 21.36 | 7.61 | 698.41 | 40.0% | 279.37 | 16% | 231.39 | 53.78 | 145.00 | 0.22 | 6.98 | 1.27 | 131.70 | 18.9% | 57.97 | 2.02 | 65.18 |
| 9 | 2035-10-27 | 0.5% | 2.2% | 3.0% | 708.22 | 22.64 | 7.92 | 738.78 | 39.5% | 291.82 | 16% | 241.85 | 53.81 | 135.00 | 0.20 | 7.39 | 1.27 | 151.80 | 20.5% | 59.84 | 2.21 | 68.81 |
| 10 | 2036-10-27 | 0.5% | 2.0% | 2.5% | 744.14 | 23.78 | 8.16 | 776.07 | 39.0% | 302.67 | 16% | 250.97 | 53.24 | 125.00 | 0.19 | 7.76 | 1.27 | 169.99 | 21.9% | 62.09 | 2.41 | 70.57 |

Interest is $3.90bn in every period.

### Operating-balance-sheet roll-forward

| P | Minimum cash | NWC | Net PP&E | Other operating capital | Operating invested capital | Debt | Distribution/(funding) |
|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 20.00 | 5.43 | 377.74 | 22.10 | 425.28 | 84.00 | -39.11 |
| 2 | 20.00 | 5.73 | 511.63 | 25.97 | 563.33 | 84.00 | -25.65 |
| 3 | 20.00 | 6.02 | 645.44 | 30.43 | 701.89 | 84.00 | -7.58 |
| 4 | 20.00 | 6.31 | 774.92 | 35.47 | 836.70 | 84.00 | 25.54 |
| 5 | 20.00 | 6.57 | 896.04 | 41.02 | 963.63 | 84.00 | 55.26 |
| 6 | 20.00 | 6.82 | 1,009.58 | 47.09 | 1,083.49 | 84.00 | 81.86 |
| 7 | 20.00 | 7.06 | 1,111.55 | 53.63 | 1,192.24 | 84.00 | 109.30 |
| 8 | 20.00 | 7.28 | 1,202.77 | 60.61 | 1,290.66 | 84.00 | 131.70 |
| 9 | 20.00 | 7.49 | 1,283.95 | 68.00 | 1,379.44 | 84.00 | 151.80 |
| 10 | 20.00 | 7.67 | 1,355.71 | 75.76 | 1,459.14 | 84.00 | 169.99 |

## O2 — Agent Interface

Direct agent, paid messaging and subscription revenue becomes material. Direct revenue first exceeds 15% in P4, but the partition test can use only two consecutive endpoints from P5 onward; it is therefore completed at P6.

### Forecast and DCF

| P | End | DAP | I/DAP | Price | Ads | Direct | RL | Revenue | Op margin | Op income | Tax | Net income | D&A | Capex | WC | Other | Legal | Owner cash | OC margin | SBC | DF | PV cash |
|---:|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2027-10-27 | 2.5% | 9.0% | 15.4% | 303.73 | 29.35 | 4.76 | 337.84 | 30.0% | 101.35 | 16% | 81.86 | 31.08 | 165.00 | 0.48 | 6.76 | 1.27 | -60.57 | -17.9% | 37.16 | 1.09 | -55.47 |
| 2 | 2028-10-27 | 2.0% | 7.0% | 8.0% | 358.01 | 44.02 | 5.95 | 407.99 | 29.5% | 120.36 | 16% | 97.82 | 37.82 | 190.00 | 0.35 | 8.16 | 1.27 | -64.14 | -15.7% | 44.06 | 1.19 | -53.80 |
| 3 | 2029-10-27 | 1.8% | 6.0% | 7.0% | 413.37 | 63.83 | 7.26 | 484.46 | 30.5% | 147.76 | 16% | 120.84 | 44.15 | 200.00 | 0.38 | 9.69 | 6.27 | -51.35 | -10.6% | 50.38 | 1.30 | -39.45 |
| 4 | 2030-10-27 | 1.5% | 5.0% | 6.0% | 466.98 | 89.36 | 8.72 | 565.06 | 32.0% | 180.82 | 16% | 148.61 | 49.22 | 195.00 | 0.40 | 11.30 | 1.27 | -10.14 | -1.8% | 56.51 | 1.42 | -7.13 |
| 5 | 2031-10-27 | 1.2% | 4.0% | 5.0% | 516.06 | 120.64 | 10.28 | 646.98 | 34.0% | 219.97 | 16% | 181.50 | 52.94 | 185.00 | 0.41 | 12.94 | 1.27 | 34.82 | 5.4% | 62.11 | 1.55 | 22.43 |
| 6 | 2032-10-27 | 1.0% | 3.0% | 4.0% | 558.33 | 150.80 | 11.83 | 720.96 | 36.0% | 259.54 | 16% | 214.74 | 55.20 | 170.00 | 0.37 | 14.42 | 1.27 | 83.88 | 11.6% | 67.05 | 1.69 | 49.49 |
| 7 | 2033-10-27 | 0.8% | 2.5% | 3.5% | 597.06 | 177.94 | 13.25 | 788.24 | 37.5% | 295.59 | 16% | 245.02 | 56.22 | 155.00 | 0.34 | 15.76 | 1.27 | 128.87 | 16.3% | 71.73 | 1.85 | 69.63 |
| 8 | 2034-10-27 | 0.7% | 2.0% | 3.0% | 631.66 | 199.29 | 14.57 | 845.52 | 38.5% | 325.53 | 16% | 270.17 | 56.49 | 145.00 | 0.29 | 16.91 | 1.27 | 163.19 | 19.3% | 75.25 | 2.02 | 80.76 |
| 9 | 2035-10-27 | 0.6% | 1.8% | 2.5% | 663.06 | 215.24 | 15.74 | 894.03 | 38.5% | 344.20 | 16% | 285.85 | 57.01 | 150.00 | 0.24 | 17.88 | 1.27 | 173.48 | 19.4% | 77.78 | 2.21 | 78.64 |
| 10 | 2036-10-27 | 0.5% | 1.5% | 2.0% | 689.90 | 226.00 | 16.52 | 932.42 | 38.0% | 354.32 | 16% | 294.35 | 58.06 | 160.00 | 0.19 | 18.65 | 1.27 | 172.30 | 18.5% | 79.26 | 2.41 | 71.53 |

### Operating-balance-sheet roll-forward

| P | Cash | NWC | Net PP&E | Other capital | Invested capital | Debt | Distribution/(funding) |
|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 20.00 | 5.48 | 387.14 | 25.58 | 438.20 | 84.00 | -60.57 |
| 2 | 20.00 | 5.83 | 539.32 | 33.74 | 598.89 | 84.00 | -64.14 |
| 3 | 20.00 | 6.21 | 695.17 | 43.43 | 764.82 | 84.00 | -51.35 |
| 4 | 20.00 | 6.62 | 840.95 | 54.73 | 922.30 | 84.00 | -10.14 |
| 5 | 20.00 | 7.03 | 973.01 | 67.67 | 1,067.71 | 84.00 | 34.82 |
| 6 | 20.00 | 7.40 | 1,087.81 | 82.09 | 1,197.29 | 84.00 | 83.88 |
| 7 | 20.00 | 7.73 | 1,186.59 | 97.85 | 1,312.18 | 84.00 | 128.87 |
| 8 | 20.00 | 8.02 | 1,275.10 | 114.76 | 1,417.89 | 84.00 | 163.19 |
| 9 | 20.00 | 8.26 | 1,368.09 | 132.65 | 1,529.00 | 84.00 | 173.48 |
| 10 | 20.00 | 8.45 | 1,470.03 | 151.29 | 1,649.77 | 84.00 | 172.30 |

## O3 — Compute Overbuild

Revenue remains healthy, but infrastructure and strategic reinvestment exceed twice D&A throughout P5–P10 and owner-cash margin remains below 8%. The common-equity floor binds.

### Forecast and DCF

| P | End | DAP | I/DAP | Price | Ads | Direct | RL | Revenue | Op margin | Op income | Tax | Net income | D&A | Capex | WC | Other | Legal | Owner cash | OC margin | SBC | DF | PV cash |
|---:|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2027-10-27 | 2.0% | 8.0% | 18.5% | 307.51 | 6.67 | 3.94 | 318.12 | 29.0% | 92.25 | 16% | 74.22 | 31.98 | 180.00 | 0.38 | 7.95 | 1.27 | -83.41 | -26.2% | 36.58 | 1.09 | -76.39 |
| 2 | 2028-10-27 | 1.5% | 5.0% | 6.0% | 347.40 | 8.67 | 4.41 | 360.47 | 27.0% | 97.33 | 16% | 78.48 | 39.18 | 200.00 | 0.21 | 9.01 | 1.27 | -92.83 | -25.8% | 40.73 | 1.19 | -77.87 |
| 3 | 2029-10-27 | 1.2% | 4.0% | 5.0% | 383.91 | 10.83 | 4.85 | 399.59 | 25.0% | 99.90 | 16% | 80.64 | 46.51 | 220.00 | 0.20 | 9.99 | 6.27 | -109.31 | -27.4% | 44.35 | 1.30 | -83.95 |
| 4 | 2030-10-27 | 1.0% | 3.0% | 4.0% | 415.36 | 13.00 | 5.24 | 433.59 | 24.0% | 104.06 | 16% | 84.14 | 53.33 | 230.00 | 0.17 | 10.84 | 1.27 | -104.81 | -24.2% | 46.83 | 1.42 | -73.75 |
| 5 | 2031-10-27 | 0.8% | 3.0% | 3.5% | 446.33 | 14.95 | 5.55 | 466.83 | 25.0% | 116.71 | 16% | 94.76 | 59.43 | 235.00 | 0.17 | 11.67 | 1.27 | -93.92 | -20.1% | 49.02 | 1.55 | -60.50 |
| 6 | 2032-10-27 | 0.6% | 2.5% | 3.0% | 474.04 | 16.74 | 5.83 | 496.61 | 26.0% | 129.12 | 16% | 105.18 | 64.32 | 230.00 | 0.15 | 12.42 | 1.27 | -74.33 | -15.0% | 50.65 | 1.69 | -43.86 |
| 7 | 2033-10-27 | 0.5% | 2.0% | 2.5% | 498.09 | 18.42 | 6.06 | 522.57 | 27.0% | 141.09 | 16% | 115.24 | 67.87 | 220.00 | 0.13 | 13.06 | 1.27 | -51.35 | -9.8% | 51.73 | 1.85 | -27.74 |
| 8 | 2034-10-27 | 0.5% | 2.0% | 2.0% | 520.80 | 19.89 | 6.24 | 546.94 | 28.0% | 153.14 | 16% | 125.36 | 70.29 | 210.00 | 0.12 | 13.67 | 1.27 | -29.41 | -5.4% | 52.51 | 2.02 | -14.55 |
| 9 | 2035-10-27 | 0.4% | 1.5% | 2.0% | 541.34 | 21.09 | 6.37 | 568.80 | 29.0% | 164.95 | 16% | 135.28 | 71.75 | 200.00 | 0.11 | 14.22 | 1.27 | -8.57 | -1.5% | 52.90 | 2.21 | -3.88 |
| 10 | 2036-10-27 | 0.4% | 1.5% | 1.5% | 559.94 | 22.14 | 6.50 | 588.57 | 30.0% | 176.57 | 16% | 145.04 | 71.96 | 183.00 | 0.10 | 14.71 | 1.27 | 17.92 | 3.0% | 52.97 | 2.41 | 7.44 |

### Operating-balance-sheet roll-forward

| P | Cash | NWC | Net PP&E | Other capital | Invested capital | Debt | Distribution/(funding) |
|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 20.00 | 5.38 | 401.24 | 26.78 | 453.40 | 84.00 | -83.41 |
| 2 | 20.00 | 5.59 | 562.06 | 35.79 | 623.44 | 84.00 | -92.83 |
| 3 | 20.00 | 5.79 | 735.55 | 45.78 | 807.12 | 84.00 | -109.31 |
| 4 | 20.00 | 5.96 | 912.22 | 56.62 | 994.80 | 84.00 | -104.81 |
| 5 | 20.00 | 6.13 | 1,087.79 | 68.29 | 1,182.20 | 84.00 | -93.92 |
| 6 | 20.00 | 6.28 | 1,253.47 | 80.70 | 1,360.45 | 84.00 | -74.33 |
| 7 | 20.00 | 6.40 | 1,405.60 | 93.77 | 1,525.77 | 84.00 | -51.35 |
| 8 | 20.00 | 6.53 | 1,545.31 | 107.44 | 1,679.28 | 84.00 | -29.41 |
| 9 | 20.00 | 6.64 | 1,673.57 | 121.66 | 1,821.86 | 84.00 | -8.57 |
| 10 | 20.00 | 6.73 | 1,784.60 | 136.38 | 1,947.71 | 84.00 | 17.92 |

## O4 — Attention Migration

The strong starting quarter is followed by simultaneous declines in DAP, time/impressions per person and real ad revenue. The P2 and P3 observations complete the two-period test at P3.

### Forecast and DCF

| P | End | DAP | I/DAP | Price | Ads | Direct | RL | Revenue | Op margin | Op income | Tax | Net income | D&A | Capex | WC | Other | Legal | Owner cash | OC margin | SBC | DF | PV cash |
|---:|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2027-10-27 | 1.0% | 4.0% | 17.4% | 290.56 | 5.77 | 3.70 | 300.03 | 30.0% | 90.01 | 16% | 72.33 | 29.88 | 145.00 | 0.18 | 1.50 | 1.27 | -45.73 | -15.2% | 31.50 | 1.09 | -41.88 |
| 2 | 2028-10-27 | -1.0% | -3.0% | 2.0% | 284.60 | 6.93 | 3.89 | 295.42 | 27.0% | 79.76 | 16% | 63.72 | 34.40 | 150.00 | -0.01 | 1.48 | 1.27 | -54.61 | -18.5% | 30.13 | 1.19 | -45.81 |
| 3 | 2029-10-27 | -2.0% | -4.0% | 1.0% | 270.43 | 7.97 | 3.89 | 282.29 | 24.0% | 67.75 | 16% | 53.63 | 37.94 | 145.00 | -0.04 | 1.41 | 6.27 | -61.07 | -21.6% | 27.66 | 1.30 | -46.90 |
| 4 | 2030-10-27 | -2.5% | -4.0% | 1.0% | 255.66 | 8.77 | 3.69 | 268.11 | 23.0% | 61.67 | 16% | 48.52 | 40.05 | 130.00 | -0.04 | 1.34 | 1.27 | -44.00 | -16.4% | 25.20 | 1.42 | -30.97 |
| 5 | 2031-10-27 | -2.5% | -3.0% | 1.5% | 245.41 | 9.47 | 3.51 | 258.39 | 23.0% | 59.43 | 16% | 46.64 | 40.94 | 115.00 | -0.03 | 1.29 | 1.27 | -29.95 | -11.6% | 23.51 | 1.55 | -19.29 |
| 6 | 2032-10-27 | -2.0% | -2.0% | 2.0% | 240.41 | 10.03 | 3.40 | 253.85 | 24.0% | 60.92 | 16% | 47.90 | 40.80 | 100.00 | -0.01 | 1.27 | 1.27 | -13.83 | -5.4% | 22.34 | 1.69 | -8.16 |
| 7 | 2033-10-27 | -1.5% | -1.0% | 2.0% | 239.12 | 10.54 | 3.40 | 253.06 | 25.0% | 63.27 | 16% | 49.87 | 40.08 | 90.00 | 0.00 | 1.27 | 1.27 | -2.59 | -1.0% | 21.51 | 1.85 | -1.40 |
| 8 | 2034-10-27 | -1.0% | 0.0% | 2.0% | 241.47 | 10.96 | 3.47 | 255.89 | 26.0% | 66.53 | 16% | 52.61 | 38.87 | 80.00 | 0.01 | 1.28 | 1.27 | 8.92 | 3.5% | 21.24 | 2.02 | 4.41 |
| 9 | 2035-10-27 | -0.5% | 1.0% | 2.0% | 247.52 | 11.29 | 3.54 | 262.34 | 27.0% | 70.83 | 16% | 56.22 | 37.54 | 75.00 | 0.02 | 1.31 | 1.27 | 16.16 | 6.2% | 21.25 | 2.21 | 7.33 |
| 10 | 2036-10-27 | 0.0% | 1.5% | 2.0% | 256.25 | 11.63 | 3.61 | 271.49 | 27.0% | 73.30 | 16% | 58.30 | 36.11 | 70.00 | 0.03 | 1.36 | 1.27 | 21.75 | 8.0% | 21.72 | 2.41 | 9.03 |

### Operating-balance-sheet roll-forward

| P | Cash | NWC | Net PP&E | Other capital | Invested capital | Debt | Distribution/(funding) |
|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 20.00 | 5.18 | 368.34 | 20.32 | 413.84 | 84.00 | -45.73 |
| 2 | 20.00 | 5.16 | 483.94 | 21.80 | 530.90 | 84.00 | -54.61 |
| 3 | 20.00 | 5.12 | 591.00 | 23.21 | 639.34 | 84.00 | -61.07 |
| 4 | 20.00 | 5.08 | 680.95 | 24.55 | 730.58 | 84.00 | -44.00 |
| 5 | 20.00 | 5.05 | 755.01 | 25.85 | 805.91 | 84.00 | -29.95 |
| 6 | 20.00 | 5.04 | 814.21 | 27.11 | 866.36 | 84.00 | -13.83 |
| 7 | 20.00 | 5.03 | 864.13 | 28.38 | 917.54 | 84.00 | -2.59 |
| 8 | 20.00 | 5.04 | 905.26 | 29.66 | 959.96 | 84.00 | 8.92 |
| 9 | 20.00 | 5.06 | 942.72 | 30.97 | 998.76 | 84.00 | 16.16 |
| 10 | 20.00 | 5.09 | 976.62 | 32.33 | 1,034.03 | 84.00 | 21.75 |

## O5 — Regulatory Fragmentation

A binding structural restriction becomes operative for twelve months by P2. Engagement remains positive, distinguishing the path from attention migration; monetization and margins fall through price, eligible impressions, duplicated systems and legal cash payments.

### Forecast and DCF

| P | End | DAP | I/DAP | Price | Ads | Direct | RL | Revenue | Op margin | Op income | Tax | Net income | D&A | Capex | WC | Other | Legal | Owner cash | OC margin | SBC | DF | PV cash |
|---:|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2027-10-27 | 2.0% | 5.0% | 16.0% | 292.77 | 7.11 | 4.26 | 304.14 | 29.0% | 88.20 | 17% | 69.97 | 30.18 | 150.00 | 0.31 | 2.43 | 1.86 | -54.45 | -17.9% | 32.85 | 1.09 | -49.87 |
| 2 | 2028-10-27 | 1.5% | 2.0% | 2.0% | 309.17 | 8.89 | 4.68 | 322.74 | 26.0% | 83.91 | 18% | 65.61 | 35.25 | 160.00 | 0.09 | 2.58 | 26.86 | -88.67 | -27.5% | 33.89 | 1.19 | -74.37 |
| 3 | 2029-10-27 | 1.0% | 0.0% | -3.0% | 302.89 | 10.67 | 5.06 | 318.62 | 23.0% | 73.28 | 18% | 56.89 | 39.27 | 155.00 | -0.02 | 2.55 | 1.86 | -63.23 | -19.8% | 32.50 | 1.30 | -48.57 |
| 4 | 2030-10-27 | 0.5% | -1.0% | -2.0% | 295.34 | 12.27 | 5.36 | 312.97 | 24.0% | 75.11 | 18% | 58.39 | 42.08 | 145.00 | -0.03 | 2.50 | 1.86 | -48.86 | -15.6% | 30.67 | 1.42 | -34.39 |
| 5 | 2031-10-27 | 0.5% | 0.0% | 0.0% | 296.81 | 13.74 | 5.63 | 316.19 | 26.0% | 82.21 | 18% | 64.21 | 43.57 | 130.00 | 0.02 | 2.53 | 1.86 | -26.63 | -8.4% | 29.72 | 1.55 | -17.15 |
| 6 | 2032-10-27 | 0.5% | 1.0% | 1.0% | 304.29 | 15.12 | 5.85 | 325.26 | 28.0% | 91.07 | 18% | 71.48 | 43.93 | 115.00 | 0.05 | 2.60 | 1.86 | -4.09 | -1.3% | 29.60 | 1.69 | -2.41 |
| 7 | 2033-10-27 | 0.5% | 1.0% | 1.5% | 313.50 | 16.33 | 6.03 | 335.86 | 29.0% | 97.40 | 18% | 76.67 | 43.64 | 105.00 | 0.05 | 2.69 | 1.86 | 10.71 | 3.2% | 29.56 | 1.85 | 5.79 |
| 8 | 2034-10-27 | 0.5% | 1.0% | 1.5% | 323.00 | 17.31 | 6.21 | 346.51 | 30.0% | 103.95 | 18% | 82.04 | 42.79 | 95.00 | 0.05 | 2.77 | 1.86 | 25.15 | 7.3% | 29.45 | 2.02 | 12.45 |
| 9 | 2035-10-27 | 0.5% | 1.0% | 1.5% | 332.78 | 18.17 | 6.33 | 357.28 | 31.0% | 110.76 | 18% | 87.62 | 41.78 | 90.00 | 0.05 | 2.86 | 1.86 | 34.63 | 9.7% | 29.65 | 2.21 | 15.70 |
| 10 | 2036-10-27 | 0.5% | 1.0% | 1.5% | 342.85 | 18.90 | 6.46 | 368.21 | 31.0% | 114.15 | 18% | 90.40 | 40.61 | 85.00 | 0.05 | 2.95 | 1.86 | 41.15 | 11.2% | 30.19 | 2.41 | 17.08 |

### Operating-balance-sheet roll-forward

| P | Cash | NWC | Net PP&E | Other capital | Invested capital | Debt | Distribution/(funding) |
|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 20.00 | 5.31 | 373.04 | 21.26 | 419.61 | 84.00 | -54.45 |
| 2 | 20.00 | 5.41 | 497.79 | 23.84 | 547.03 | 84.00 | -88.67 |
| 3 | 20.00 | 5.39 | 613.52 | 26.39 | 665.29 | 84.00 | -63.23 |
| 4 | 20.00 | 5.36 | 716.44 | 28.89 | 770.69 | 84.00 | -48.86 |
| 5 | 20.00 | 5.37 | 802.88 | 31.42 | 859.67 | 84.00 | -26.63 |
| 6 | 20.00 | 5.42 | 873.95 | 34.02 | 933.39 | 84.00 | -4.09 |
| 7 | 20.00 | 5.47 | 935.31 | 36.71 | 997.49 | 84.00 | 10.71 |
| 8 | 20.00 | 5.52 | 987.51 | 39.48 | 1,052.52 | 84.00 | 25.15 |
| 9 | 20.00 | 5.58 | 1,035.74 | 42.34 | 1,103.66 | 84.00 | 34.63 |
| 10 | 20.00 | 5.63 | 1,080.13 | 45.29 | 1,151.05 | 84.00 | 41.15 |

## O6 — Funding Reset

The representative path incurs large infrastructure and legal outflows, then misses a funded obligation at P2. Current common receives no restructuring recovery [J].

| P | End | Revenue | Op margin | Net income | D&A | Capex | WC | Other | Legal | Owner cash | OC margin | DF | PV cash |
|---:|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2027-10-27 | 309.90 | 25.0% | 61.80 | 31.68 | 175.00 | 0.34 | 9.30 | 10.00 | -101.15 | -32.6% | 1.09 | -92.64 |
| 2 | 2028-10-27 | 295.45 | 15.0% | 33.95 | 40.13 | 220.00 | -0.07 | 8.86 | 35.00 | -189.71 | -64.2% | 1.19 | -159.12 |
| 3–10 | — | Restructured | — | — | — | — | — | — | — | — | — | — | — |

At P2, modeled operating invested capital is $638.66bn, but the coercive reset makes that book amount unavailable to current common. Pre-event operating PV is -$251.76bn; adding $62.449bn excess assets produces -$189.31bn, or -$73.46 per share unfloored. The reported value is **$0**.

## Partition-rule tests

Thresholds:

- **Reset:** funded obligation missed, coercive exchange, bankruptcy, receivership or liquidation.
- **Regulation:** qualifying binding restriction operating for at least twelve months.
- **Agent annual test:** direct revenue ≥15% and direct owner cash positive; two consecutive endpoints within P5–P10.
- **Attention annual test:** real ad revenue, DAP and time all decline and substitution is the cause; two consecutive endpoints.
- **Compute annual test:** `(capex + strategic reinvestment) / D&A > 2`, owner-cash margin below 8%, engagement is not O4, and weakness is attributed to infrastructure; two consecutive endpoints in P5–P10.

`A`, `M`, and `C` are annual pass flags. “Trigger” is the first point at which the required pair or immediate condition assigns the outcome.

### O1 tests

| P | Reset | Regulation | Direct share / direct cash / A | Real ads / DAP / time / M | Reinvestment÷D&A / OC margin / C | Trigger |
|---:|---:|---:|---|---|---|---|
| 1 | 0 | 0 | 2.2% / 0.72 / 0 | 31.3% / 2.5% / 10.0% / 0 | 5.19 / -11.9% / 0 | — |
| 2 | 0 | 0 | 2.4% / 1.12 / 0 | 14.8% / 1.8% / 7.0% / 0 | 4.81 / -6.6% / 0 | — |
| 3 | 0 | 0 | 2.6% / 1.63 / 0 | 12.3% / 1.5% / 6.0% / 0 | 4.36 / -1.7% / 0 | — |
| 4 | 0 | 0 | 2.8% / 2.23 / 0 | 9.9% / 1.2% / 5.0% / 0 | 3.96 / 5.1% / 0 | — |
| 5 | 0 | 0 | 2.9% / 2.89 / 0 | 7.6% / 1.0% / 4.0% / 0 | 3.59 / 9.9% / 0 | — |
| 6 | 0 | 0 | 3.0% / 3.60 / 0 | 6.4% / 0.8% / 3.5% / 0 | 3.32 / 13.5% / 0 | — |
| 7 | 0 | 0 | 3.0% / 3.96 / 0 | 5.2% / 0.7% / 3.0% / 0 | 3.05 / 16.7% / 0 | — |
| 8 | 0 | 0 | 3.1% / 4.27 / 0 | 4.1% / 0.6% / 2.5% / 0 | 2.83 / 18.9% / 0 | — |
| 9 | 0 | 0 | 3.1% / 4.53 / 0 | 3.2% / 0.5% / 2.2% / 0 | 2.65 / 20.5% / 0 | — |
| 10 | 0 | 0 | 3.1% / 4.76 / 0 | 2.5% / 0.5% / 2.0% / 0 | 2.49 / 21.9% / 0 | **O1 residual** |

### O2 tests

| P | Reset | Regulation | Direct share / direct cash / A | Real ads / DAP / time / M | Reinvestment÷D&A / OC margin / C | Trigger |
|---:|---:|---:|---|---|---|---|
| 1 | 0 | 0 | 8.7% / -11.74 / 0 | 25.8% / 2.5% / 9.0% / 0 | 5.53 / -17.9% / 0 | — |
| 2 | 0 | 0 | 10.8% / -11.01 / 0 | 15.0% / 2.0% / 7.0% / 0 | 5.24 / -15.7% / 0 | — |
| 3 | 0 | 0 | 13.2% / -6.38 / 0 | 12.6% / 1.8% / 6.0% / 0 | 4.75 / -10.6% / 0 | — |
| 4 | 0 | 0 | 15.8% / 4.47 / 0 | 10.2% / 1.5% / 5.0% / 0 | 4.19 / -1.8% / 0 | — |
| 5 | 0 | 0 | 18.6% / 14.48 / 1 | 7.8% / 1.2% / 4.0% / 0 | 3.74 / 5.4% / 0 | First eligible A |
| 6 | 0 | 0 | 20.9% / 27.14 / 1 | 5.6% / 1.0% / 3.0% / 0 | 3.34 / 11.6% / 0 | **O2, second A** |
| 7 | 0 | 0 | 22.6% / 39.15 / 1 | 4.3% / 0.8% / 2.5% / 0 | 3.04 / 16.3% / 0 | O2 |
| 8 | 0 | 0 | 23.6% / 49.82 / 1 | 3.2% / 0.7% / 2.0% / 0 | 2.87 / 19.3% / 0 | O2 |
| 9 | 0 | 0 | 24.1% / 58.11 / 1 | 2.4% / 0.6% / 1.8% / 0 | 2.94 / 19.4% / 0 | O2 |
| 10 | 0 | 0 | 24.2% / 63.28 / 1 | 1.5% / 0.5% / 1.5% / 0 | 3.08 / 18.5% / 0 | O2 |

### O3 tests

| P | Reset | Regulation | Direct share / direct cash / A | Real ads / DAP / time / M | Reinvestment÷D&A / OC margin / C | Trigger |
|---:|---:|---:|---|---|---|---|
| 1 | 0 | 0 | 2.1% / -2.00 / 0 | 27.3% / 2.0% / 8.0% / 0 | 5.88 / -26.2% / 0 | — |
| 2 | 0 | 0 | 2.4% / -2.17 / 0 | 10.2% / 1.5% / 5.0% / 0 | 5.33 / -25.8% / 0 | — |
| 3 | 0 | 0 | 2.7% / -2.17 / 0 | 7.8% / 1.2% / 4.0% / 0 | 4.95 / -27.4% / 0 | — |
| 4 | 0 | 0 | 3.0% / -1.95 / 0 | 5.6% / 1.0% / 3.0% / 0 | 4.52 / -24.2% / 0 | — |
| 5 | 0 | 0 | 3.2% / -1.50 / 0 | 4.8% / 0.8% / 3.0% / 0 | 4.15 / -20.1% / 1 | First C |
| 6 | 0 | 0 | 3.4% / -0.84 / 0 | 3.6% / 0.6% / 2.5% / 0 | 3.77 / -15.0% / 1 | **O3, second C** |
| 7 | 0 | 0 | 3.5% / 0.00 / 0 | 2.5% / 0.5% / 2.0% / 0 | 3.43 / -9.8% / 1 | O3 |
| 8 | 0 | 0 | 3.6% / 0.60 / 0 | 2.0% / 0.5% / 2.0% / 0 | 3.18 / -5.4% / 1 | O3 |
| 9 | 0 | 0 | 3.7% / 1.05 / 0 | 1.4% / 0.4% / 1.5% / 0 | 2.99 / -1.5% / 1 | O3 |
| 10 | 0 | 0 | 3.8% / 1.11 / 0 | 0.9% / 0.4% / 1.5% / 0 | 2.75 / 3.0% / 1 | O3 |

### O4 tests

| P | Reset | Regulation | Direct share / direct cash / A | Real ads / DAP / time / M | Reinvestment÷D&A / OC margin / C | Trigger |
|---:|---:|---:|---|---|---|---|
| 1 | 0 | 0 | 1.9% / 0.29 / 0 | 20.3% / 1.0% / 4.0% / 0 | 4.90 / -15.2% / 0 | — |
| 2 | 0 | 0 | 2.3% / 0.35 / 0 | -4.4% / -1.0% / -3.0% / 1 | First M |
| 3 | 0 | 0 | 2.8% / 0.40 / 0 | -7.3% / -2.0% / -4.0% / 1 | 3.86 / -21.6% / 0 | **O4, second M** |
| 4 | 0 | 0 | 3.3% / 0.44 / 0 | -7.8% / -2.5% / -4.0% / 1 | 3.28 / -16.4% / 0 | O4 |
| 5 | 0 | 0 | 3.7% / 0.47 / 0 | -6.3% / -2.5% / -3.0% / 1 | 2.84 / -11.6% / 0 | O4 |
| 6 | 0 | 0 | 4.0% / 0.50 / 0 | -4.4% / -2.0% / -2.0% / 1 | 2.48 / -5.4% / 0 | O4 |
| 7 | 0 | 0 | 4.2% / 0.53 / 0 | -3.0% / -1.5% / -1.0% / 1 | 2.28 / -1.0% / 0 | O4 |
| 8 | 0 | 0 | 4.3% / 0.55 / 0 | -1.5% / -1.0% / 0.0% / 0 | 2.09 / 3.5% / 0 | O4 remains assigned |
| 9 | 0 | 0 | 4.3% / 0.56 / 0 | 0.0% / -0.5% / 1.0% / 0 | 2.03 / 6.2% / 0 | O4 |
| 10 | 0 | 0 | 4.3% / 0.58 / 0 | 1.0% / 0.0% / 1.5% / 0 | 1.98 / 8.0% / 0 | O4 |

The compute flag is zero even where numerical reinvestment conditions are high because engagement meets O4, expressly failing O3’s “engagement not O4” condition.

### O5 tests

| P | Reset | Qualifying regulation | Direct share / direct cash / A | Real ads / DAP / time / M | Reinvestment÷D&A / OC margin / C | Trigger |
|---:|---:|---:|---|---|---|---|
| 1 | 0 | 0 | 2.3% / -0.71 / 0 | 21.2% / 2.0% / 5.0% / 0 | 5.05 / -17.9% / 0 | — |
| 2 | 0 | 1 | 2.8% / -0.89 / 0 | 3.0% / 1.5% / 2.0% / 0 | 4.61 / -27.5% / 0 | **O5** |
| 3 | 0 | 1 | 3.3% / -0.53 / 0 | -4.4% / 1.0% / 0.0% / 0 | 4.01 / -19.8% / 0 | O5 |
| 4 | 0 | 1 | 3.9% / 0.00 / 0 | -4.9% / 0.5% / -1.0% / 0 | 3.51 / -15.6% / 0 | O5 |
| 5 | 0 | 1 | 4.3% / 0.00 / 0 | -2.0% / 0.5% / 0.0% / 0 | 3.04 / -8.4% / 0 | O5 |
| 6 | 0 | 1 | 4.6% / 0.30 / 0 | 0.0% / 0.5% / 1.0% / 0 | 2.68 / -1.3% / 0 | O5 |
| 7 | 0 | 1 | 4.9% / 0.49 / 0 | 0.5% / 0.5% / 1.0% / 0 | 2.47 / 3.2% / 0 | O5 |
| 8 | 0 | 1 | 5.0% / 0.69 / 0 | 0.5% / 0.5% / 1.0% / 0 | 2.28 / 7.3% / 0 | O5 |
| 9 | 0 | 1 | 5.1% / 0.91 / 0 | 0.5% / 0.5% / 1.0% / 0 | 2.22 / 9.7% / 0 | O5 |
| 10 | 0 | 1 | 5.1% / 0.95 / 0 | 0.5% / 0.5% / 1.0% / 0 | 2.17 / 11.2% / 0 | O5 |

The compute flag is zero because the modeled weakness is attributed to regulation and legal payments, not infrastructure underutilization.

### O6 tests

| P | Reset | Regulation | Direct share / direct cash / A | Real ads / DAP / time / M | Trigger |
|---:|---:|---:|---|---|---|
| 1 | 0 | 0 | 2.3% / -3.63 / 0 | 23.5% / 1.5% / 6.0% / 0 | — |
| 2 | 1 | 0 | 2.7% / -3.99 / 0 | -7.3% / 0.0% / -2.0% / 0 | **O6** |
| 3–10 | 1 | Not tested | Not tested | Not tested | O6 by precedence |

No representative forecast completes another outcome’s full test. O4 and O5 meet some numerical compute conditions, but respectively fail O3’s engagement and causal-attribution conditions. The ordered rule therefore assigns exactly one outcome in every schedule.

## Terminal economics and valuation

For O1–O5:

```text
Terminal value at P10
= P11 owner cash / (0.0919 - g)

Equity value
= Σ(P1:P10 owner cash / 1.0919^t)
+ terminal value / 1.0919^10
+ 62.449

Per-share value = equity value / 2.577241253
```

| ID | P11 revenue | Terminal margin | P11 NI | D&A | Capex | WC | Other reinvestment | Total reinvestment | Reinvestment rate | `g / rate` | Balance-sheet incremental return | P10 growth | Terminal value |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| O1 | 799.35 | 39.0% | 258.59 | 54.84 | 128.75 | 0.12 | 7.99 | 82.02 | 31.7% | **9.5%** | **11.4%** | 5.0% | 2,852.53 |
| O2 | 960.39 | 38.0% | 303.28 | 59.80 | 164.80 | 0.14 | 19.21 | 124.34 | 41.0% | 7.3% | 7.0% | 4.3% | 2,890.75 |
| O3 | 603.29 | 30.0% | 148.75 | 73.76 | 187.57 | 0.07 | 15.08 | 128.97 | 86.7% | 2.9% | 7.8% | 3.5% | 295.73 |
| O4 | 276.92 | 27.0% | 59.53 | 36.83 | 71.40 | 0.02 | 1.38 | 35.97 | 60.4% | 3.3% | 5.9% | 3.5% | 327.64 |
| O5 | 375.58 | 31.0% | 92.27 | 41.42 | 86.70 | 0.04 | 3.00 | 48.32 | 52.4% | 3.8% | 5.9% | 3.1% | 611.31 |

Only O1 has a modeled terminal return on new capital above the 9.19% hurdle. That excess is supported by research’s structural messaging contact/group network: retained demand and participant value persist while monetization occurs within the existing network. O2’s agent and data advantages remain outcome-dependent, so its terminal returns were faded below `r`. O3–O5 are also below `r`.

The balance-sheet return is `(P10 net income − P9 net income) / (P10 invested capital − P9 invested capital)`. Because normalized NWC is judgmental and strategic assets are rolled without amortization, it is a cross-check rather than a separate valuation input.

### Value and sensitivities

“Pre-fade” holds P3 margin, D&A, capex and strategic-reinvestment ratios through the terminal calculation.

| ID | Operating PV | Excess assets | Equity value | Base per share | `r − 100bp` | `r + 100bp` | P3 ratios held |
|---|---:|---:|---:|---:|---:|---:|---:|
| O1 | 1,486.47 | 62.45 | 1,548.92 | **$601.00** | $752.37 | $493.42 | $143.26 |
| O2 | 1,416.66 | 62.45 | 1,479.10 | **$573.91** | $727.02 | $465.20 | -$114.28; $0 floor |
| O3 | -332.31 | 62.45 | -269.86 | **$0.00**; -$104.71 unfloored | $0; -$96.83 unfloored | $0; -$108.91 unfloored | -$522.34; $0 floor |
| O4 | -37.62 | 62.45 | 24.83 | **$9.63** | $22.77 | $0.43 | -$163.83; $0 floor |
| O5 | 78.03 | 62.45 | 140.48 | **$54.51** | $81.01 | $35.45 | -$204.87; $0 floor |
| O6 | -251.76 | 62.45 | -189.31 | **$0.00**; -$73.46 unfloored | $0; -$74.93 unfloored | $0; -$72.01 unfloored | Not applicable |

The pre-fade sensitivity shows that O1 and O2’s values require current infrastructure intensity to decline materially. This is not hidden in terminal value: the explicit schedules maintain high capital intensity for several years before the fade.

## Financing and limitations

- O1–O5 require owner funding during their early negative-owner-cash years. The schedules value those shortfalls at 9.19%, hold shares fixed, and assume no net borrowing.
- This policy assumption conflicts with Meta’s filing, which says it may seek additional debt or equity financing, and with the preferred/forward offering announced October 26. The financing was not outstanding on the valuation date, and no dilution is introduced.
- Dividends, buybacks, acquisitions and debt principal refinancing are not separately forecast. Acquisitions and strategic investments enter the owner-cash bridge and operating capital.
- The model cannot establish the exact timing or appellate outcome of the New Mexico judgment, the contingent $5.3bn multistate payments, or the precise accounting classification of the $121.41bn commitments due in 2027. Their path-specific treatment is therefore judgmental.
- O3’s zero value does not mean the operating business has no economic value; it means the required owner funding on the representative overbuild path exceeds the discounted later equity cash receipts and separately valued excess assets.

## Change log

| Finding | ID | Probability before → after | Value before → after |
|---|---|---:|---:|
| Advertising productivity and terminal fade modeled | O1 | 42% → 42% | Not set → $601.00 |
| Direct platform revenue reaches partition threshold | O2 | 17% → 17% | Not set → $573.91 |
| Sustained infrastructure reinvestment exhausts equity value | O3 | 21% → 21% | Not set → $0.00 |
| Attention loss and slow capital adjustment | O4 | 9% → 9% | Not set → $9.63 |
| Binding structural restrictions and legal cash | O5 | 10% → 10% | Not set → $54.51 |
| P2 coercive funding reset and zero recovery | O6 | 1% → 1% | Not set → $0.00 |

Outcome table:

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | Core Flywheel | 42% | $601.00 |
| O2 | Agent Interface | 17% | $573.91 |
| O3 | Compute Overbuild | 21% | $0.00 |
| O4 | Attention Migration | 9% | $9.63 |
| O5 | Regulatory Fragmentation | 10% | $54.51 |
| O6 | Funding Reset | 1% | $0.00 |
|  | **Probability-weighted scenario value** | **100%** | **$356.30** |