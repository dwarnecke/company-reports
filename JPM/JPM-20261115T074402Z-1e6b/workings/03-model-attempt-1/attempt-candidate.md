Constants — `r = 0.0515 Treasury 10-year (2026-11-13) + 0.0441 implied ERP (2026-11-01) = 0.0956`; valuation date `2026-11-15`; diluted shares `2,660.009509m`; excess assets `$0`; `L = $531,499m debt / $903,867m invested capital = 58.802788%`; schedules are USD millions except per-share values.

# JPMorgan Chase & Co. — Model stage

Evidence was retrieved 2026-11-15, 01:44–02:25 CST. “Fact” means reported by a primary source, “derived” means reproduced arithmetic, and “judgment” means a model assumption.

The reproducible decimal model is [03-model-dcf.ps1](</C:/Users/Dylan/projects/company-reports/JPM/JPM-20261115T074402Z-1e6b/workings/03-model-dcf.ps1>).

## Rate and opening position

The newest Treasury observation available on the valuation date was the **5.15% nominal 10-year par yield on November 13, 2026**. [U.S. Treasury, *Daily Treasury Par Yield Curve Rates*, 2026 table, 11/13/2026 row, 10-year column](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value=2026&type=daily_treasury_yield_curve). **Fact.**

Damodaran’s newest monthly trailing-12-month adjusted-payout implied U.S. equity risk premium was **4.41% on November 1, 2026**. [Aswath Damodaran, *Equity Risk Premiums*, November 1, 2026 observation](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm). **Fact.**

The decimal calculation is:

`r = 0.0515 + 0.0441 = 0.0956`, or **9.56%**. **Derived.** No country spread, beta adjustment, debt weighting, or valuation result enters this hurdle.

At September 30, 2026:

| Balance-sheet item | Amount | Treatment |
|---|---:|---|
| Total assets | 5,091,545 | Operating assets |
| Deposits, repos, trading and other operating liabilities, including VIE funding | 4,187,678 | Operating funding |
| Short-term borrowings | 71,339 | Valuation debt |
| Long-term debt | 460,160 | Valuation debt |
| Total valuation debt | 531,499 | Numerator of `L` |
| Stockholders’ equity | 372,368 | Includes 21,040 preferred equity |
| Invested capital | 903,867 | Debt plus equity |
| Operating liabilities/assets | 82.247687% | Derived funded share |
| Debt/invested capital, `L` | 58.802788% | Used in all operating outcomes |

The balances come from the [3Q26 Form 10-Q, consolidated balance sheet, p. 94](https://www.sec.gov/Archives/edgar/data/19617/000162828026069523/jpm-20260930.htm). The filing states that consolidated-VIE assets settle the corresponding liabilities and holders generally lack recourse to JPM’s general credit; the $28,228m VIE beneficial interests are therefore operating, asset-linked funding rather than valuation debt. Deposits, repos and trading liabilities likewise fund banking and client assets, and their cost remains in operating net revenue. **Fact and classification judgment.**

The latest balance sheet predates the valuation date by 46 days. I roll it forward at the central outcome’s 4.0% annual operating-balance growth:

| Pro forma opening balance at 2026-11-15 | Amount |
|---|---:|
| Assets | 5,117,212.0 |
| Operating liabilities | 4,208,788.5 |
| Debt | 534,178.3 |
| Equity | 374,245.1 |
| Invested capital | 908,423.5 |

This is a **judgment-derived opening balance**, not a reported November balance. Only capital needed to support the rolled-forward balance sheet is retained. Earnings or distributions attributable to October 1–November 15 are before the valuation date and are not included as future receipts or separately valued cash.

## Normalized starting economics

Reported TTM revenue was $203,153m. Identified revenue one-offs were the $4,600m Visa gain, $1,026m equity-investment gains and $(1,061)m securities losses, producing normalized revenue of **$198,588m**. Normalized expense is $105,770m after reversing the $326m FDIC-assessment release; normalized provision is $10,220m after reversing the $2,200m Apple commitment provision.

| TTM operating base | Amount |
|---|---:|
| CCB managed revenue | 80,407 |
| CIB managed revenue, less $263m equity gain | 90,078 |
| AWM managed revenue | 26,650 |
| Corporate, normalized | 4,532 |
| Total managed revenue | 201,667 |
| Managed-to-GAAP reconciliation | (3,079) |
| Normalized GAAP revenue | 198,588 |
| D&A | 9,896 |
| SBC expense | 4,138 |
| Valuation-debt interest | 20,129 |

The segment bridge is FY2025 plus 9M26 minus 9M25, using [3Q26 Form 10-Q, Note 25, pp. 188–190](https://www.sec.gov/Archives/edgar/data/19617/000162828026069523/jpm-20260930.htm) and the [2025 Form 10-K, Note 32, pp. 305–309](https://www.sec.gov/Archives/edgar/data/19617/000162828026008131/jpm-20251231.htm). The TTM debt-interest bridge uses Note 6 of both filings; the interim inputs—$1,633m/$1,732m short-term and $13,470m/$13,434m long-term interest for 9M26/9M25—are at [3Q26 10-Q, Note 6, p. 131](https://www.sec.gov/Archives/edgar/data/19617/000162828026069523/jpm-20260930.htm). **Facts and derived amounts.**

Because reported segment revenue already reflects current debt funding, each forecast adds back embedded TTM debt interest at 10.1361% of revenue and then charges the modeled rate on opening valuation debt. That prevents both omitting interest and deducting it twice.

## Period 1

Period 1 is November 16, 2026 through November 15, 2027. Management did not guide total revenue, common margin, D&A, capex or tax. The “guidance” revenue below is therefore a clearly labeled derivation: 4Q26 NII guidance of $28.0bn plus 3Q26 noninterest revenue of $23.136bn, annualized. The implied margin also assumes the 3Q provision, 24% tax rate and preferred claim. Formal guidance itself was $28.0bn 4Q NII, $25.5bn NII ex-Markets, $27.5bn adjusted expense, and $106.2bn FY26 NII. [3Q26 10-Q, Outlook, p. 8](https://www.sec.gov/Archives/edgar/data/19617/000162828026069523/jpm-20260930.htm).

The normalized latest-quarter run rate removes the $658m pretax/$498m after-tax securities loss: annualized revenue is $203.320bn and normalized common margin is 30.364%. Standalone quarterly D&A is not disclosed; the $10.112bn comparator is 9M26 D&A annualized.

| Outcome | Line | Outcome period 1 | Guidance comparator | Latest run rate | Management target or signed contract |
|---|---|---:|---:|---:|---|
| O1 | Revenue | 210,432.1 | 204,544 derived | 203,320 normalized | Apple agreement adds over $20bn card balances around January 2028, outside period 1 |
| O1 | Common margin | 31.56% | 30.33% derived | 30.36% | No margin target |
| O1 | Capex | 10,311.2 | Not guided | Not disclosed | None |
| O1 | D&A | 10,311.2 | Not guided | 10,112 9M proxy | None |
| O1 | Tax rate | 23.5% | Not guided | 24.0% | None |
| O2 | Revenue | 206,535.1 | 204,544 derived | 203,320 normalized | Apple closing outside period 1 |
| O2 | Common margin | 30.10% | 30.33% derived | 30.36% | Through-cycle ROTCE target is not a period-1 margin target |
| O2 | Capex | 10,120.2 | Not guided | Not disclosed | None |
| O2 | D&A | 10,120.2 | Not guided | 10,112 9M proxy | None |
| O2 | Tax rate | 23.5% | Not guided | 24.0% | None |
| O3 | Revenue | 203,790.1 | 204,544 derived | 203,320 normalized | Final capital rules remain pending |
| O3 | Common margin | 27.46% | 30.33% derived | 30.36% | None |
| O3 | Capex | 9,985.7 | Not guided | Not disclosed | None |
| O3 | D&A | 9,985.7 | Not guided | 10,112 9M proxy | None |
| O3 | Tax rate | 23.5% | Not guided | 24.0% | None |
| O4 | Revenue | 200,886.5 | 204,544 derived | 203,320 normalized | No signed disintermediation event |
| O4 | Common margin | 24.28% | 30.33% derived | 30.36% | None |
| O4 | Capex | 9,843.4 | Not guided | Not disclosed | None |
| O4 | D&A | 9,843.4 | Not guided | 10,112 9M proxy | None |
| O4 | Tax rate | 23.5% | Not guided | 24.0% | None |
| O5 | Revenue | 191,001.3 | 204,544 derived | 203,320 normalized | No signed new activity restriction |
| O5 | Common margin | 15.31% | 30.33% derived | 30.36% | None |
| O5 | Capex | 9,359.1 | Not guided | Not disclosed | None |
| O5 | D&A | 9,359.1 | Not guided | 10,112 9M proxy | None |
| O5 | Tax rate | 24.0% | Not guided | 24.0% | None |
| O6 | Revenue | 192,769.4 | 204,544 derived | 203,320 normalized | Apple balances not acquired during period 1 |
| O6 | Common margin | 2.63% | 30.33% derived | 30.36% | Fed stress result, not company guidance |
| O6 | Capex | 9,445.7 | Not guided | Not disclosed | None |
| O6 | D&A | 9,445.7 | Not guided | 10,112 9M proxy | None |
| O6 | Tax rate | 20.0% | Not guided | 24.0% | Lower rate reflects limited recognition/mix of stress-period tax benefits |

O1 revenue is 2.88% above the derived guidance comparator. The justification is the continuing segment momentum already visible in 3Q26—CCB/CIB/AWM quarterly revenue increased 9%/14%/14%—combined with the outcome’s share-gain mechanism. [3Q26 10-Q, Segment results, pp. 21–29](https://www.sec.gov/Archives/edgar/data/19617/000162828026069523/jpm-20260930.htm).

O4’s margin is 20% below the normalized run rate because its mechanism is deposit/payment/wealth pricing and share erosion with sticky network and compliance costs. O5’s 49.6% reduction reflects activity limits, remediation expense and legal/control losses. O6’s approximately 91% reduction reflects the Fed-sized credit, trading and counterparty stress. The O6 20% tax rate is a judgment reflecting loss mix and imperfect realization of tax benefits.

The Apple agreement is not pulled into period 1: JPM expects more than $20bn of balances to close approximately 24 months after January 7, 2026, subject to approvals. [JPMorgan Chase, *Chase to become new issuer of Apple Card*, January 7, 2026](https://www.jpmorganchase.com/newsroom/press-releases/2026/chase-to-become-new-issuer-of-apple-card).

## Forecast assumptions

Percentages below run from periods 1 through 10.

```text
O1 Scale Compounding
CCB:  6.0, 6.2, 6.0, 5.7, 5.3, 5.0, 4.7, 4.4, 4.1, 3.75
CIB:  5.8, 6.2, 5.8, 5.4, 5.0, 4.7, 4.4, 4.1, 3.9, 3.75
AWM:  7.0, 7.0, 6.6, 6.2, 5.8, 5.3, 4.9, 4.5, 4.1, 3.75
Corp: 2.5, 3.0, 3.2, 3.4, 3.5, 3.6, 3.7, 3.75, 3.75, 3.75
Expense ratio: 53.0, 52.8, 52.6, 52.4, 52.2, 52.1, 52.0, 52.0, 52.0, 52.0
Provision ratio: 5.0, 4.9, 4.8, 4.7, 4.7, 4.7, 4.7, 4.7, 4.7, 4.7
IC growth: 4.5, 5.0, 5.0, 4.8, 4.5, 4.2, 4.0, 3.8, 3.75, 3.75

O2 Franchise Durability
CCB:  4.0, 4.0, 3.8, 3.7, 3.6, 3.5, 3.4, 3.4, 3.5, 3.5
CIB:  3.8, 3.7, 3.5, 3.4, 3.3, 3.2, 3.2, 3.3, 3.4, 3.5
AWM:  5.2, 5.0, 4.7, 4.4, 4.1, 3.8, 3.6, 3.5, 3.5, 3.5
Corp: 1.0, 1.5, 2.0, 2.5, 2.8, 3.0, 3.2, 3.4, 3.5, 3.5
Expense ratio: 54.5, 54.2, 54.0, 53.8, 53.7, 53.6, 53.5, 53.5, 53.5, 53.5
Provision ratio: 5.2, 5.2, 5.1, 5.0, 5.0, 5.0, 5.0, 5.0, 5.0, 5.0
IC growth: 3.5, 3.5, 3.4, 3.3, 3.2, 3.2, 3.2, 3.3, 3.4, 3.5

O3 Capital Constraint
CCB:  2.5, 2.5, 2.4, 2.4, 2.5, 2.6, 2.8, 2.9, 3.1, 3.25
CIB:  2.5, 2.4, 2.3, 2.3, 2.4, 2.6, 2.8, 2.9, 3.1, 3.25
AWM:  4.0, 3.8, 3.5, 3.2, 3.0, 2.9, 2.9, 3.0, 3.1, 3.25
Corp: -1.0, 0.0, 1.0, 1.5, 2.0, 2.5, 2.8, 3.0, 3.2, 3.25
Expense ratio: 56.5, 56.5, 56.0, 55.7, 55.4, 55.2, 55.0, 55.0, 55.0, 55.0
Provision ratio: 6.5, 6.5, 6.3, 6.1, 6.0, 5.9, 5.8, 5.8, 5.8, 5.8
IC growth: 5.0, 5.0, 4.8, 4.5, 4.0, 3.8, 3.5, 3.4, 3.3, 3.25

O4 Distribution Erosion
CCB:  0.5, -0.5, -1.0, -0.5, 0.0, 0.8, 1.5, 2.0, 2.3, 2.5
CIB:  2.0, 1.5, 1.0, 1.0, 1.2, 1.5, 1.8, 2.1, 2.3, 2.5
AWM:  1.0, 0.0, -1.0, -0.5, 0.0, 0.8, 1.5, 2.0, 2.3, 2.5
Corp: -3.0, -2.0, -1.0, 0.0, 0.5, 1.0, 1.5, 2.0, 2.3, 2.5
Expense ratio: 60.0, 61.0, 61.0, 60.5, 60.0, 59.5, 59.0, 58.5, 58.0, 58.0
Provision ratio: 7.0, 7.5, 7.5, 7.3, 7.0, 6.7, 6.4, 6.2, 6.0, 6.0
IC growth: 1.5, 1.0, 0.5, 0.5, 1.0, 1.5, 1.8, 2.0, 2.3, 2.5

O5 Controls Constraint
CCB:  -4.0, -3.0, -1.0, 1.0, 2.0, 2.8, 3.2, 3.2, 3.1, 3.0
CIB:  -3.0, -2.0, 0.0, 1.5, 2.5, 3.0, 3.3, 3.2, 3.1, 3.0
AWM:  -5.0, -4.0, -2.0, 0.0, 1.5, 2.5, 3.0, 3.2, 3.1, 3.0
Corp: -10.0, -8.0, -4.0, 0.0, 1.5, 2.5, 3.0, 3.1, 3.0, 3.0
Expense ratio: 65.0, 67.0, 65.0, 61.0, 58.0, 56.0, 55.0, 54.5, 54.0, 54.0
Provision ratio: 7.0, 7.5, 7.0, 6.5, 6.0, 5.7, 5.5, 5.4, 5.3, 5.3
Other-loss ratio: 6.0, 5.0, 3.0, 1.0, 0, 0, 0, 0, 0, 0
IC growth: 3.0, 3.0, 2.5, 2.0, 2.0, 2.5, 2.8, 3.0, 3.0, 3.0

O6 Credit Impairment
CCB:  -3.0, -2.0, 0.0, 2.0, 3.5, 4.0, 3.8, 3.5, 3.2, 3.0
CIB:  -2.0, -1.0, 1.0, 2.5, 3.5, 3.8, 3.6, 3.3, 3.1, 3.0
AWM:  -5.0, -3.0, 0.0, 2.0, 3.5, 4.0, 3.8, 3.5, 3.2, 3.0
Corp: -8.0, -5.0, -2.0, 0.0, 1.5, 2.5, 3.0, 3.1, 3.0, 3.0
Expense ratio: 57.0, 57.0, 56.0, 55.0, 54.0, 54.0, 53.8, 53.6, 53.5, 53.5
Provision ratio: 25.0, 20.0, 12.0, 8.0, 6.0, 5.5, 5.2, 5.0, 5.0, 5.0
Other-loss ratio: 13.0, 16.5, 10.0, 3.0, 1.0, 0, 0, 0, 0, 0
IC growth before special retention: 0.0, 0.0, 0.5, 1.0, 2.0, 2.5, 2.8, 3.0, 3.0, 3.0
```

In O6 periods 1–2, positive common income is retained. Total invested capital therefore increases by common income divided by `(1-L)`, rather than by the zero preliminary IC-growth input, leaving owner cash at zero.

Common D&A ratios are 4.90%, 4.85%, 4.80%, 4.70%, 4.60%, 4.50%, 4.40%, 4.30%, 4.20% and 4.10%. Because JPM does not separately disclose capex, capex equals D&A as a maintenance proxy. This is a judgment constrained by the reported 2021–2025 D&A/revenue range of 4.47%–6.52%; material growth capital is instead captured in the invested-capital roll-forward. Working-capital investment is zero because bank loans, securities and funding are incorporated in operating assets, liabilities and other reinvestment.

SBC ratios are 2.05%, 2.03%, 2.01%, 2.00%, 1.99%, 1.98%, 1.98%, 1.97%, 1.97% and 1.97%. SBC remains inside expense and is never added back.

Debt rates are 4.00%, 4.30%, 4.55%, 4.75%, 4.90%, 5.00%, 5.10%, 5.15%, 5.20% and 5.25%. The starting rate follows the 3.79% TTM interest/debt relationship; the terminal 5.25% is a judgment for sustainable refinancing near the current 5.15% Treasury yield. JPM’s 2025 modified weighted-average long-term-debt rate was 4.75%, and contractual maturities were $42,589m in 2026, $232,318m in 2027–2030 and $160,299m thereafter. [2025 Form 10-K, Note 20, p. 281](https://www.sec.gov/Archives/edgar/data/19617/000162828026008131/jpm-20251231.htm).

## O1 — Scale Compounding

The modeled path converts continued share gains and cross-sell into 3.75% terminal growth, approximately 31% common margins and 22%–25% owner-cash margins. Value is **$357.44/share**, or **$212.09** with net borrowing set to zero.

Income schedule:

| P | End | CCB | CIB | AWM | Corp | Recon | Revenue | Expense | Provision | Debt interest | Tax | Common NI | Margin | SBC |
|---:|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2027-11-15 | 85,231.4 | 95,302.5 | 28,515.5 | 4,645.3 | (3,262.6) | 210,432.1 | 111,529.0 | 10,521.6 | 21,367.1 | 20,760.8 | 66,414.1 | 31.56% | 4,313.9 |
| 2 | 2028-11-15 | 90,515.8 | 101,211.3 | 30,511.6 | 4,784.7 | (3,466.1) | 223,557.2 | 118,038.2 | 10,954.3 | 24,003.3 | 21,907.0 | 70,145.3 | 31.38% | 4,538.2 |
| 3 | 2029-11-15 | 95,946.7 | 107,081.5 | 32,525.3 | 4,937.8 | (3,671.8) | 236,819.6 | 124,567.1 | 11,367.3 | 26,668.8 | 23,081.8 | 73,969.7 | 31.23% | 4,760.1 |
| 4 | 2030-11-15 | 101,415.7 | 112,863.9 | 34,541.9 | 5,105.7 | (3,876.9) | 250,050.3 | 131,026.4 | 11,752.4 | 29,233.1 | 24,295.2 | 77,919.6 | 31.16% | 5,001.0 |
| 5 | 2031-11-15 | 106,790.7 | 118,507.1 | 36,545.4 | 5,284.4 | (4,078.4) | 263,049.1 | 137,311.6 | 12,363.3 | 31,603.7 | 25,481.8 | 81,782.4 | 31.09% | 5,234.7 |
| 6 | 2032-11-15 | 112,130.2 | 124,077.0 | 38,482.3 | 5,474.6 | (4,277.5) | 275,886.6 | 143,736.9 | 12,966.7 | 33,699.9 | 26,660.1 | 85,618.1 | 31.03% | 5,462.6 |
| 7 | 2033-11-15 | 117,400.4 | 129,536.4 | 40,367.9 | 5,677.1 | (4,473.2) | 288,508.6 | 150,024.5 | 13,559.9 | 35,817.6 | 27,812.3 | 89,368.8 | 30.98% | 5,712.5 |
| 8 | 2034-11-15 | 122,566.0 | 134,847.3 | 42,184.4 | 5,890.0 | (4,664.1) | 300,823.7 | 156,428.3 | 14,138.7 | 37,615.5 | 28,936.2 | 93,027.6 | 30.92% | 5,926.2 |
| 9 | 2035-11-15 | 127,591.2 | 140,106.4 | 43,914.0 | 6,110.9 | (4,850.9) | 312,871.6 | 162,693.2 | 14,705.0 | 39,424.0 | 30,024.1 | 96,569.1 | 30.87% | 6,163.6 |
| 10 | 2036-11-15 | 132,375.9 | 145,360.4 | 45,560.8 | 6,340.1 | (5,032.8) | 324,604.3 | 168,794.2 | 15,256.4 | 41,295.7 | 31,057.6 | 99,933.4 | 30.79% | 6,394.7 |

Owner cash and balance sheet:

| P | D&A | Capex | WC | Other reinvestment | Net borrowing | Owner cash | OCF margin | Assets | Operating liabilities | Debt | Equity | IC | DF | PV |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 10,311.2 | 10,311.2 | 0 | 40,879.1 | 24,038.0 | 49,573.0 | 23.56% | 5,422,410.7 | 4,473,108.2 | 558,216.4 | 391,086.2 | 949,302.5 | .912742 | 45,247.4 |
| 2 | 10,842.5 | 10,842.5 | 0 | 47,465.1 | 27,910.8 | 50,591.0 | 22.63% | 5,760,616.8 | 4,763,849.1 | 586,127.2 | 410,640.5 | 996,767.7 | .833098 | 42,147.2 |
| 3 | 11,367.3 | 11,367.3 | 0 | 49,838.4 | 29,306.4 | 53,437.7 | 22.56% | 6,102,363.3 | 5,055,757.2 | 615,433.5 | 431,172.5 | 1,046,606.0 | .760403 | 40,634.2 |
| 4 | 11,752.4 | 11,752.4 | 0 | 50,237.1 | 29,540.8 | 57,223.3 | 22.88% | 6,443,291.4 | 5,346,448.3 | 644,974.3 | 451,868.8 | 1,096,843.1 | .694052 | 39,715.9 |
| 5 | 12,100.3 | 12,100.3 | 0 | 49,357.9 | 29,023.8 | 61,448.3 | 23.36% | 6,778,244.7 | 5,632,043.6 | 673,998.2 | 472,202.9 | 1,146,201.1 | .633490 | 38,926.9 |
| 6 | 12,414.9 | 12,414.9 | 0 | 48,140.4 | 28,307.9 | 65,785.5 | 23.85% | 7,109,040.4 | 5,914,698.9 | 702,306.1 | 492,035.4 | 1,194,341.5 | .578213 | 38,038.0 |
| 7 | 12,694.4 | 12,694.4 | 0 | 47,773.7 | 28,092.2 | 69,687.3 | 24.15% | 7,434,283.9 | 6,192,168.8 | 730,398.4 | 511,716.8 | 1,242,115.2 | .527759 | 36,778.1 |
| 8 | 12,935.4 | 12,935.4 | 0 | 47,200.4 | 27,755.1 | 73,582.4 | 24.46% | 7,751,619.6 | 6,462,304.0 | 758,153.5 | 531,162.1 | 1,289,315.6 | .481708 | 35,445.2 |
| 9 | 13,140.6 | 13,140.6 | 0 | 48,349.3 | 28,430.8 | 76,650.6 | 24.50% | 8,062,069.5 | 6,724,404.6 | 786,584.3 | 551,080.6 | 1,337,664.9 | .439675 | 33,701.3 |
| 10 | 13,308.8 | 13,308.8 | 0 | 50,162.4 | 29,496.9 | 79,267.9 | 24.42% | 8,364,397.1 | 6,976,569.8 | 816,081.2 | 571,746.2 | 1,387,827.3 | .401310 | 31,811.0 |

## O2 — Franchise Durability

Existing positions remain durable without the O1 share-gain flywheel. Value is **$295.78/share**, or **$183.05** with no net borrowing.

Income schedule:

| P | End | CCB | CIB | AWM | Corp | Recon | Revenue | Expense | Provision | Debt interest | Tax | Common NI | Margin | SBC |
|---:|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2027-11-15 | 83,623.3 | 93,501.0 | 28,035.8 | 4,577.3 | (3,202.2) | 206,535.1 | 112,561.7 | 10,739.8 | 21,367.1 | 19,458.2 | 62,173.8 | 30.10% | 4,234.0 |
| 2 | 2028-11-15 | 86,968.2 | 96,960.5 | 29,437.6 | 4,646.0 | (3,328.6) | 214,683.7 | 116,358.6 | 11,163.6 | 23,773.6 | 20,009.9 | 63,969.6 | 29.80% | 4,358.1 |
| 3 | 2029-11-15 | 90,273.0 | 100,354.1 | 30,821.2 | 4,738.9 | (3,453.4) | 222,733.8 | 120,276.3 | 11,359.4 | 26,036.2 | 20,595.0 | 65,874.3 | 29.58% | 4,476.9 |
| 4 | 2030-11-15 | 93,613.1 | 103,766.2 | 32,177.3 | 4,857.4 | (3,579.0) | 230,834.9 | 124,189.2 | 11,541.7 | 28,104.8 | 21,243.2 | 67,984.5 | 29.45% | 4,616.7 |
| 5 | 2031-11-15 | 96,983.2 | 107,190.4 | 33,496.6 | 4,993.4 | (3,704.9) | 238,958.6 | 128,320.8 | 11,947.9 | 29,949.1 | 21,846.0 | 69,946.8 | 29.27% | 4,755.3 |
| 6 | 2032-11-15 | 100,377.6 | 110,620.5 | 34,769.4 | 5,143.2 | (3,830.8) | 247,079.9 | 132,434.8 | 12,354.0 | 31,538.2 | 22,512.3 | 72,115.7 | 29.19% | 4,892.2 |
| 7 | 2033-11-15 | 103,790.4 | 114,160.4 | 36,021.1 | 5,307.8 | (3,958.6) | 255,321.1 | 136,596.8 | 12,766.1 | 33,198.4 | 23,180.2 | 74,290.1 | 29.10% | 5,055.4 |
| 8 | 2034-11-15 | 107,319.3 | 117,927.7 | 37,281.9 | 5,488.2 | (4,092.0) | 263,925.1 | 141,199.9 | 13,196.3 | 34,596.7 | 23,895.7 | 76,619.1 | 29.03% | 5,199.3 |
| 9 | 2035-11-15 | 111,075.5 | 121,937.2 | 38,586.7 | 5,680.3 | (4,233.4) | 273,046.3 | 146,079.8 | 13,652.3 | 36,085.3 | 24,652.7 | 79,083.4 | 28.96% | 5,379.0 |
| 10 | 2036-11-15 | 114,963.1 | 126,205.0 | 39,937.3 | 5,879.1 | (4,381.6) | 282,602.9 | 151,192.6 | 14,130.1 | 37,671.0 | 25,439.7 | 81,645.3 | 28.89% | 5,567.3 |

Owner cash and balance sheet:

| P | D&A | Capex | WC | Other reinvestment | Net borrowing | Owner cash | OCF margin | Assets | Operating liabilities | Debt | Equity | IC | DF | PV |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 10,120.2 | 10,120.2 | 0 | 31,794.8 | 18,696.2 | 49,075.2 | 23.76% | 5,321,993.9 | 4,381,775.6 | 552,874.6 | 387,343.7 | 940,218.3 | .912742 | 44,793.0 |
| 2 | 10,412.2 | 10,412.2 | 0 | 32,907.6 | 19,350.6 | 50,412.5 | 23.48% | 5,531,966.3 | 4,558,840.4 | 572,225.2 | 400,900.8 | 973,125.9 | .833098 | 41,998.6 |
| 3 | 10,691.2 | 10,691.2 | 0 | 33,086.3 | 19,455.7 | 52,243.7 | 23.46% | 5,739,400.7 | 4,733,188.5 | 591,680.8 | 414,531.4 | 1,006,212.2 | .760403 | 39,726.3 |
| 4 | 10,849.2 | 10,849.2 | 0 | 33,205.0 | 19,525.5 | 54,305.0 | 23.53% | 5,948,150.8 | 4,908,733.5 | 611,206.3 | 428,210.9 | 1,039,417.2 | .694052 | 37,690.5 |
| 5 | 10,992.1 | 10,992.1 | 0 | 33,261.4 | 19,558.6 | 56,244.0 | 23.54% | 6,157,481.5 | 5,084,803.0 | 630,764.9 | 441,913.7 | 1,072,678.6 | .633490 | 35,630.0 |
| 6 | 11,118.6 | 11,118.6 | 0 | 34,325.7 | 20,184.5 | 57,974.5 | 23.46% | 6,366,750.0 | 5,259,745.7 | 650,949.4 | 456,054.9 | 1,107,004.3 | .578213 | 33,521.6 |
| 7 | 11,234.1 | 11,234.1 | 0 | 35,424.1 | 20,830.4 | 59,696.3 | 23.38% | 6,579,109.1 | 5,436,680.7 | 671,779.8 | 470,648.7 | 1,142,428.4 | .527759 | 31,505.3 |
| 8 | 11,348.8 | 11,348.8 | 0 | 37,700.1 | 22,168.7 | 61,087.7 | 23.15% | 6,800,816.1 | 5,620,687.5 | 693,948.5 | 486,180.1 | 1,180,128.6 | .481708 | 29,426.4 |
| 9 | 11,467.9 | 11,467.9 | 0 | 40,124.4 | 23,594.2 | 62,553.2 | 22.91% | 7,035,852.3 | 5,815,599.3 | 717,542.8 | 502,710.2 | 1,220,252.9 | .439675 | 27,503.1 |
| 10 | 11,586.7 | 11,586.7 | 0 | 42,708.9 | 25,114.0 | 64,050.5 | 22.66% | 7,282,107.1 | 6,019,145.3 | 742,656.8 | 520,305.0 | 1,262,961.8 | .401310 | 25,704.1 |

## O3 — Capital Constraint

Capital and liquidity rules cause balance-sheet capital to grow faster than revenue. Value is **$215.40/share**, or **$91.57** with no net borrowing.

Income schedule:

| P | End | CCB | CIB | AWM | Corp | Recon | Revenue | Expense | Provision | Debt interest | Tax | Common NI | Margin | SBC |
|---:|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2027-11-15 | 82,417.2 | 92,330.0 | 27,716.0 | 4,486.7 | (3,159.7) | 203,790.1 | 115,141.4 | 13,246.4 | 21,367.1 | 17,552.5 | 55,970.0 | 27.46% | 4,177.7 |
| 2 | 2028-11-15 | 84,477.6 | 94,545.9 | 28,769.2 | 4,486.7 | (3,241.0) | 209,038.3 | 118,106.7 | 13,587.5 | 24,118.2 | 17,487.4 | 55,757.9 | 26.67% | 4,243.5 |
| 3 | 2029-11-15 | 86,505.1 | 96,720.4 | 29,776.1 | 4,531.5 | (3,321.2) | 214,211.9 | 119,958.7 | 13,495.4 | 26,796.4 | 17,783.4 | 56,721.7 | 26.48% | 4,305.7 |
| 4 | 2030-11-15 | 88,581.2 | 98,945.0 | 30,729.0 | 4,599.5 | (3,402.5) | 219,452.2 | 122,234.9 | 13,386.6 | 29,317.0 | 18,038.0 | 57,550.5 | 26.22% | 4,389.0 |
| 5 | 2031-11-15 | 90,795.7 | 101,319.7 | 31,650.8 | 4,691.5 | (3,488.0) | 224,969.7 | 124,633.2 | 13,498.2 | 31,603.7 | 18,338.8 | 58,529.8 | 26.02% | 4,476.9 |
| 6 | 2032-11-15 | 93,156.4 | 103,954.0 | 32,568.7 | 4,808.8 | (3,580.1) | 230,907.8 | 127,461.1 | 13,623.6 | 33,538.7 | 18,727.0 | 59,793.4 | 25.89% | 4,572.0 |
| 7 | 2033-11-15 | 95,764.8 | 106,864.7 | 33,513.2 | 4,943.4 | (3,680.8) | 237,405.3 | 130,572.9 | 13,769.5 | 35,509.4 | 19,180.0 | 61,268.0 | 25.81% | 4,700.6 |
| 8 | 2034-11-15 | 98,542.0 | 109,963.8 | 34,518.6 | 5,091.7 | (3,788.2) | 244,327.9 | 134,380.4 | 14,171.0 | 37,112.5 | 19,605.9 | 62,654.4 | 25.64% | 4,813.3 |
| 9 | 2035-11-15 | 101,596.8 | 113,372.6 | 35,588.7 | 5,254.7 | (3,905.7) | 251,907.1 | 138,548.9 | 14,610.6 | 38,746.9 | 20,100.5 | 64,264.6 | 25.51% | 4,962.6 |
| 10 | 2036-11-15 | 104,898.7 | 117,057.3 | 36,745.3 | 5,425.5 | (4,032.6) | 260,094.1 | 143,051.7 | 15,085.5 | 40,410.4 | 20,658.8 | 66,081.9 | 25.41% | 5,123.9 |

Owner cash and balance sheet:

| P | D&A | Capex | WC | Other reinvestment | Net borrowing | Owner cash | OCF margin | Assets | Operating liabilities | Debt | Equity | IC | DF | PV |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 9,985.7 | 9,985.7 | 0 | 45,421.2 | 26,708.9 | 37,257.8 | 18.28% | 5,251,260.8 | 4,297,416.2 | 560,887.3 | 392,957.4 | 953,844.7 | .912742 | 34,006.7 |
| 2 | 10,138.4 | 10,138.4 | 0 | 47,692.2 | 28,044.4 | 36,110.1 | 17.27% | 5,386,496.0 | 4,384,959.1 | 588,931.6 | 412,605.3 | 1,001,536.9 | .833098 | 30,083.2 |
| 3 | 10,282.2 | 10,282.2 | 0 | 48,073.8 | 28,268.7 | 36,916.7 | 17.23% | 5,519,809.0 | 4,470,198.4 | 617,200.3 | 432,410.3 | 1,049,610.7 | .760403 | 28,071.6 |
| 4 | 10,314.3 | 10,314.3 | 0 | 47,232.5 | 27,774.0 | 38,092.0 | 17.36% | 5,654,839.8 | 4,557,996.7 | 644,974.3 | 451,868.8 | 1,096,843.1 | .694052 | 26,437.9 |
| 5 | 10,348.6 | 10,348.6 | 0 | 43,873.7 | 25,799.0 | 40,455.0 | 17.98% | 5,797,015.2 | 4,656,298.4 | 670,773.3 | 469,943.5 | 1,140,716.9 | .633490 | 25,627.9 |
| 6 | 10,390.9 | 10,390.9 | 0 | 43,347.2 | 25,489.4 | 41,935.6 | 18.16% | 5,950,027.9 | 4,765,963.8 | 696,262.7 | 487,801.4 | 1,184,064.1 | .578213 | 24,247.7 |
| 7 | 10,445.8 | 10,445.8 | 0 | 41,442.2 | 24,369.2 | 44,195.0 | 18.62% | 6,117,455.1 | 4,891,948.8 | 720,631.9 | 504,874.4 | 1,225,506.3 | .527759 | 23,324.3 |
| 8 | 10,506.1 | 10,506.1 | 0 | 41,667.2 | 24,501.5 | 45,488.6 | 18.62% | 6,295,837.2 | 5,028,663.6 | 745,133.4 | 522,040.2 | 1,267,173.6 | .481708 | 21,912.2 |
| 9 | 10,580.1 | 10,580.1 | 0 | 41,816.7 | 24,589.4 | 47,037.3 | 18.67% | 6,491,137.3 | 5,182,147.0 | 769,722.8 | 539,267.5 | 1,308,990.3 | .439675 | 20,681.1 |
| 10 | 10,663.9 | 10,663.9 | 0 | 42,542.2 | 25,016.0 | 48,555.7 | 18.67% | 6,702,099.3 | 5,350,566.8 | 794,738.8 | 556,793.7 | 1,351,532.5 | .401310 | 19,485.9 |

## O4 — Distribution Erosion

Consumer, payments and wealth distribution weakens while the institutional franchise erodes more slowly. Value is **$192.96/share**, or **$142.27** without net borrowing.

Income schedule:

| P | End | CCB | CIB | AWM | Corp | Recon | Revenue | Expense | Provision | Debt interest | Tax | Common NI | Margin | SBC |
|---:|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2027-11-15 | 80,809.0 | 91,879.6 | 26,916.5 | 4,396.0 | (3,114.6) | 200,886.5 | 120,531.9 | 14,062.1 | 21,367.1 | 15,342.5 | 48,775.9 | 24.28% | 4,118.2 |
| 2 | 2028-11-15 | 80,405.0 | 93,257.8 | 26,916.5 | 4,308.1 | (3,128.2) | 201,759.2 | 123,073.1 | 15,131.9 | 23,314.2 | 14,262.2 | 45,259.1 | 22.43% | 4,095.7 |
| 3 | 2029-11-15 | 79,600.9 | 94,190.3 | 26,647.3 | 4,265.0 | (3,125.4) | 201,578.3 | 122,962.8 | 15,118.4 | 24,916.4 | 13,868.0 | 43,975.8 | 21.82% | 4,051.7 |
| 4 | 2030-11-15 | 79,202.9 | 95,132.2 | 26,514.1 | 4,265.0 | (3,131.6) | 201,982.7 | 122,199.5 | 14,744.7 | 26,141.7 | 13,951.9 | 44,248.9 | 21.91% | 4,039.7 |
| 5 | 2031-11-15 | 79,202.9 | 96,273.8 | 26,514.1 | 4,286.4 | (3,149.4) | 203,127.8 | 121,876.7 | 14,218.9 | 27,102.0 | 14,222.0 | 45,128.3 | 22.22% | 4,042.2 |
| 6 | 2032-11-15 | 79,836.6 | 97,717.9 | 26,726.2 | 4,329.2 | (3,185.0) | 205,424.9 | 122,227.8 | 13,763.5 | 27,931.7 | 14,646.1 | 46,508.8 | 22.64% | 4,067.4 |
| 7 | 2033-11-15 | 81,034.1 | 99,476.9 | 27,127.1 | 4,394.2 | (3,237.3) | 208,795.0 | 123,189.0 | 13,362.9 | 28,917.7 | 15,154.9 | 48,165.1 | 23.07% | 4,134.1 |
| 8 | 2034-11-15 | 82,654.8 | 101,565.9 | 27,669.6 | 4,482.0 | (3,303.5) | 213,068.8 | 124,645.3 | 13,210.3 | 29,726.8 | 15,764.6 | 50,149.7 | 23.54% | 4,197.5 |
| 9 | 2035-11-15 | 84,555.8 | 103,901.9 | 28,306.0 | 4,585.1 | (3,379.5) | 217,969.4 | 126,422.3 | 13,078.2 | 30,615.7 | 16,437.5 | 52,340.3 | 24.01% | 4,294.0 |
| 10 | 2036-11-15 | 86,669.7 | 106,499.4 | 29,013.7 | 4,699.8 | (3,464.0) | 223,418.7 | 129,582.8 | 13,405.1 | 31,621.0 | 16,792.0 | 53,494.5 | 23.94% | 4,401.3 |

Owner cash and balance sheet:

| P | D&A | Capex | WC | Other reinvestment | Net borrowing | Owner cash | OCF margin | Assets | Operating liabilities | Debt | Equity | IC | DF | PV |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 9,843.4 | 9,843.4 | 0 | 13,626.4 | 8,012.7 | 43,162.2 | 21.49% | 5,176,439.6 | 4,254,389.8 | 542,191.0 | 379,858.8 | 922,049.8 | .912742 | 39,395.9 |
| 2 | 9,785.3 | 9,785.3 | 0 | 9,220.5 | 5,421.9 | 41,460.5 | 20.55% | 5,198,927.3 | 4,267,656.9 | 547,612.9 | 383,657.4 | 931,270.3 | .833098 | 34,540.7 |
| 3 | 9,675.8 | 9,675.8 | 0 | 4,656.4 | 2,738.1 | 42,057.6 | 20.86% | 5,194,265.5 | 4,258,338.8 | 550,351.0 | 385,575.7 | 935,926.7 | .760403 | 31,980.7 |
| 4 | 9,493.2 | 9,493.2 | 0 | 4,679.6 | 2,751.8 | 42,321.0 | 20.95% | 5,204,685.8 | 4,264,079.5 | 553,102.7 | 387,503.6 | 940,606.3 | .694052 | 29,373.0 |
| 5 | 9,343.9 | 9,343.9 | 0 | 9,406.1 | 5,531.0 | 41,253.2 | 20.31% | 5,234,194.2 | 4,284,181.8 | 558,633.8 | 391,378.6 | 950,012.4 | .633490 | 26,133.5 |
| 6 | 9,244.1 | 9,244.1 | 0 | 14,250.2 | 8,379.5 | 40,638.1 | 19.78% | 5,293,385.7 | 4,329,123.1 | 567,013.3 | 397,249.3 | 964,262.6 | .578213 | 23,497.5 |
| 7 | 9,187.0 | 9,187.0 | 0 | 17,356.7 | 10,206.2 | 41,014.6 | 19.64% | 5,380,225.1 | 4,398,605.8 | 577,219.5 | 404,399.8 | 981,619.3 | .527759 | 21,645.8 |
| 8 | 9,162.0 | 9,162.0 | 0 | 19,632.4 | 11,544.4 | 42,061.7 | 19.74% | 5,490,353.8 | 4,489,102.1 | 588,763.9 | 412,487.8 | 1,001,251.7 | .481708 | 20,261.5 |
| 9 | 9,154.7 | 9,154.7 | 0 | 23,028.8 | 13,541.6 | 42,853.1 | 19.66% | 5,616,631.9 | 4,592,351.4 | 602,305.5 | 421,975.0 | 1,024,280.5 | .439675 | 18,841.4 |
| 10 | 9,160.2 | 9,160.2 | 0 | 25,607.0 | 15,057.6 | 42,945.1 | 19.22% | 5,757,047.7 | 4,707,160.2 | 617,363.1 | 432,524.4 | 1,049,887.5 | .401310 | 17,234.3 |

## O5 — Controls Constraint

A new formal restriction produces three to four years of remediation and customer loss before cure. Value is **$171.63/share**, or **$86.56** without net borrowing.

Income schedule:

| P | End | Revenue | Expense | Provision | Other loss | Debt interest | Tax | Common NI | Margin | SBC |
|---:|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2027-11-15 | 191,001.3 | 124,150.8 | 13,370.1 | 11,460.1 | 21,367.1 | 9,603.2 | 29,241.0 | 15.31% | 3,915.5 |
| 2 | 2028-11-15 | 185,681.5 | 124,406.6 | 13,926.1 | 9,284.1 | 23,658.8 | 7,974.4 | 24,083.3 | 12.97% | 3,769.3 |
| 3 | 2029-11-15 | 184,317.7 | 119,806.5 | 12,902.2 | 5,529.5 | 25,785.3 | 9,354.4 | 28,453.3 | 15.44% | 3,704.8 |
| 4 | 2030-11-15 | 186,312.5 | 113,650.6 | 12,110.3 | 1,863.1 | 27,591.7 | 11,995.6 | 36,816.9 | 19.76% | 3,726.3 |
| 5 | 2031-11-15 | 190,331.7 | 110,392.4 | 11,419.9 | 0 | 29,032.3 | 13,813.1 | 43,797.1 | 23.01% | 3,787.6 |
| 6 | 2032-11-15 | 195,754.2 | 109,622.3 | 11,158.0 | 0 | 30,217.2 | 15,180.6 | 48,248.8 | 24.65% | 3,875.9 |
| 7 | 2033-11-15 | 202,052.5 | 111,128.9 | 11,112.9 | 0 | 31,592.1 | 16,144.2 | 51,385.6 | 25.43% | 4,000.6 |
| 8 | 2034-11-15 | 208,514.4 | 113,640.3 | 11,259.8 | 0 | 32,795.1 | 16,909.3 | 53,876.0 | 25.84% | 4,107.7 |
| 9 | 2035-11-15 | 214,974.4 | 116,086.2 | 11,393.6 | 0 | 34,106.9 | 17,666.7 | 56,341.9 | 26.21% | 4,235.0 |
| 10 | 2036-11-15 | 221,423.6 | 119,568.8 | 11,735.5 | 0 | 35,467.9 | 18,117.4 | 57,808.8 | 26.11% | 4,362.0 |

Segment revenues for periods 1 and 10 are respectively CCB $77,190.7m/$88,785.5m, CIB $87,375.7m/$103,877.0m, AWM $25,317.5m/$27,971.8m, Corporate $4,078.8m/$4,222.3m and reconciliation $(2,961.4)m/$(3,433.1)m. Intermediate figures follow the exact annual driver sequence above.

Owner cash and balance sheet:

| P | D&A | Capex | Other reinvestment | Net borrowing | Owner cash | OCF margin | Assets | Operating liabilities | Debt | Equity | IC | PV |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 9,359.1 | 9,359.1 | 27,252.7 | 16,025.4 | 18,013.6 | 9.43% | 4,921,718.2 | 3,986,042.0 | 550,203.7 | 385,472.5 | 935,676.2 | 16,441.8 |
| 2 | 9,005.6 | 9,005.6 | 28,070.3 | 16,506.1 | 12,519.2 | 6.74% | 4,784,638.8 | 3,820,892.3 | 566,709.8 | 397,036.7 | 963,746.5 | 10,429.7 |
| 3 | 8,847.3 | 8,847.3 | 24,093.7 | 14,167.7 | 18,527.4 | 10.05% | 4,749,496.4 | 3,761,656.2 | 580,877.5 | 406,962.6 | 987,840.1 | 14,088.3 |
| 4 | 8,756.7 | 8,756.7 | 19,756.8 | 11,617.6 | 28,677.7 | 15.39% | 4,800,897.2 | 3,793,300.3 | 592,495.1 | 415,101.8 | 1,007,596.9 | 19,903.8 |
| 5 | 8,755.3 | 8,755.3 | 20,151.9 | 11,849.9 | 35,495.1 | 18.65% | 4,904,463.0 | 3,876,714.2 | 604,345.0 | 423,403.9 | 1,027,748.9 | 22,485.8 |
| 6 | 8,808.9 | 8,808.9 | 25,693.7 | 15,108.6 | 37,663.7 | 19.24% | 5,044,190.3 | 3,990,747.7 | 619,453.6 | 433,989.0 | 1,053,442.6 | 21,777.6 |
| 7 | 8,890.3 | 8,890.3 | 29,496.4 | 17,344.7 | 39,233.9 | 19.42% | 5,206,484.9 | 4,123,545.9 | 636,798.3 | 446,140.7 | 1,082,939.0 | 20,706.0 |
| 8 | 8,966.1 | 8,966.1 | 32,488.2 | 19,103.9 | 40,491.8 | 19.42% | 5,372,994.5 | 4,257,567.3 | 655,902.3 | 459,524.9 | 1,115,427.2 | 19,505.2 |
| 9 | 9,028.9 | 9,028.9 | 33,462.8 | 19,677.1 | 42,556.1 | 19.80% | 5,539,456.3 | 4,390,566.4 | 675,579.3 | 473,310.6 | 1,148,890.0 | 18,710.9 |
| 10 | 9,078.4 | 9,078.4 | 34,466.7 | 20,267.4 | 43,609.5 | 19.70% | 5,705,640.0 | 4,522,283.3 | 695,846.7 | 487,510.0 | 1,183,356.7 | 17,500.9 |

Working-capital investment is zero in every period.

## O6 — Credit Impairment

The first two years retain all positive earnings; years 3–5 repair the balance sheet and the intact franchise subsequently normalizes. The first two modeled loan provisions total $86.1bn, with additional trading/counterparty and other stress losses, compared with the Fed’s $96.9bn nine-quarter loan-loss estimate. The Fed still projected a 12.6% minimum and 15.0% ending CET1 ratio. [Federal Reserve, *2026 Stress Test Results*, Table A.17, p. 44](https://www.federalreserve.gov/publications/files/2026-dfast-results-20260624.pdf).

Value is **$203.20/share**, or **$132.73** without net borrowing.

Income schedule:

| P | End | Revenue | Expense | Provision | Other loss | Debt interest | Tax | Common NI | Margin | SBC |
|---:|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2027-11-15 | 192,769.4 | 109,878.5 | 48,192.3 | 25,060.0 | 21,367.1 | 1,562.1 | 5,079.4 | 2.63% | 3,951.8 |
| 2 | 2028-11-15 | 189,410.8 | 107,964.2 | 37,882.2 | 31,252.8 | 23,281.4 | 1,645.8 | 5,414.3 | 2.86% | 3,845.0 |
| 3 | 2029-11-15 | 190,193.4 | 106,508.3 | 22,823.2 | 19,019.3 | 24,986.6 | 7,588.1 | 27,376.9 | 14.39% | 3,822.9 |
| 4 | 2030-11-15 | 194,355.4 | 106,895.5 | 15,548.4 | 5,830.7 | 26,215.4 | 13,104.4 | 45,292.1 | 23.30% | 3,887.1 |
| 5 | 2031-11-15 | 201,081.4 | 108,584.0 | 12,064.9 | 2,010.8 | 27,313.6 | 16,442.7 | 53,878.2 | 26.79% | 4,001.5 |
| 6 | 2032-11-15 | 208,882.0 | 112,796.3 | 11,488.5 | 0 | 28,428.5 | 18,175.2 | 57,997.0 | 27.77% | 4,135.9 |
| 7 | 2033-11-15 | 216,596.3 | 116,528.8 | 11,263.0 | 0 | 29,722.0 | 19,043.7 | 60,824.2 | 28.08% | 4,288.6 |
| 8 | 2034-11-15 | 223,962.5 | 120,043.9 | 11,198.1 | 0 | 30,853.7 | 19,873.4 | 63,525.3 | 28.36% | 4,412.1 |
| 9 | 2035-11-15 | 231,018.4 | 123,594.8 | 11,550.9 | 0 | 32,087.9 | 20,492.2 | 65,539.7 | 28.37% | 4,551.1 |
| 10 | 2036-11-15 | 237,948.9 | 127,302.7 | 11,897.4 | 0 | 33,368.3 | 21,032.3 | 67,297.8 | 28.28% | 4,687.6 |

Owner cash and balance sheet:

| P | D&A | Capex | Other reinvestment | Net borrowing | Owner cash | OCF margin | Assets | Operating liabilities | Debt | Equity | IC | PV |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 9,445.7 | 9,445.7 | 12,329.6 | 7,250.1 | 0 | 0.00% | 4,967,278.0 | 4,046,524.9 | 541,428.5 | 379,324.6 | 920,753.1 | 0 |
| 2 | 9,186.4 | 9,186.4 | 13,142.3 | 7,728.0 | 0 | 0.00% | 4,880,734.1 | 3,946,838.7 | 549,156.5 | 384,738.8 | 933,895.4 | 0 |
| 3 | 9,129.3 | 9,129.3 | 4,669.5 | 2,745.8 | 25,453.2 | 13.38% | 4,900,899.7 | 3,962,334.8 | 551,902.3 | 386,662.5 | 938,564.8 | 19,354.7 |
| 4 | 9,134.7 | 9,134.7 | 9,385.6 | 5,519.0 | 41,425.4 | 21.31% | 5,008,146.5 | 4,060,196.0 | 557,421.3 | 390,529.2 | 947,950.5 | 28,751.4 |
| 5 | 9,249.7 | 9,249.7 | 18,959.0 | 11,148.4 | 46,067.6 | 22.91% | 5,181,461.6 | 4,214,552.1 | 568,569.7 | 398,339.7 | 966,909.5 | 29,183.4 |
| 6 | 9,399.7 | 9,399.7 | 24,172.7 | 14,214.2 | 48,038.5 | 23.00% | 5,382,468.3 | 4,391,386.0 | 582,784.0 | 408,298.2 | 991,082.2 | 27,776.5 |
| 7 | 9,530.2 | 9,530.2 | 27,750.3 | 16,318.0 | 49,391.8 | 22.80% | 5,581,249.5 | 4,562,417.0 | 599,101.9 | 419,730.6 | 1,018,832.5 | 26,067.0 |
| 8 | 9,630.4 | 9,630.4 | 30,565.0 | 17,973.1 | 50,933.4 | 22.74% | 5,771,060.7 | 4,721,663.2 | 617,075.0 | 432,322.5 | 1,049,397.5 | 24,535.0 |
| 9 | 9,702.8 | 9,702.8 | 31,481.9 | 18,512.2 | 52,570.0 | 22.76% | 5,952,877.5 | 4,871,998.0 | 635,587.2 | 445,292.2 | 1,080,879.4 | 23,113.7 |
| 10 | 9,755.9 | 9,755.9 | 32,426.4 | 19,067.6 | 53,939.1 | 22.67% | 6,131,463.8 | 5,018,158.0 | 654,654.9 | 458,651.0 | 1,113,305.8 | 21,646.3 |

Working-capital investment is zero throughout.

## O7 — Resolution Event

| Component | Amount |
|---|---:|
| Pre-event common receipts | 0 |
| Common recovery | 0 |
| Unfloored common value | 0 |
| Equity floor | 0 |
| Per-share value | **$0.00** |

The representative mechanism assumes that a combined liquidity, operational or loss event materially worse than the supervisory severe case exhausts usable buffers and private funding before a common distribution. Because evidence does not support a positive common recovery once this outcome’s resolution condition is met, zero recovery is a **judgment**, not a sourced bankruptcy-recovery statistic.

## Owner-cash bridge

The period-1 bridge demonstrates the policy calculation once per operating outcome:

| ID | Normalized common NI | + D&A | − Capex | − WC | − Other reinvestment | + Net borrowing | Owner cash |
|---|---:|---:|---:|---:|---:|---:|---:|
| O1 | 66,414.1 | 10,311.2 | (10,311.2) | 0 | (40,879.1) | 24,038.0 | 49,573.0 |
| O2 | 62,173.8 | 10,120.2 | (10,120.2) | 0 | (31,794.8) | 18,696.2 | 49,075.2 |
| O3 | 55,970.0 | 9,985.7 | (9,985.7) | 0 | (45,421.2) | 26,708.9 | 37,257.8 |
| O4 | 48,775.9 | 9,843.4 | (9,843.4) | 0 | (13,626.4) | 8,012.7 | 43,162.2 |
| O5 | 29,241.0 | 9,359.1 | (9,359.1) | 0 | (27,252.7) | 16,025.4 | 18,013.6 |
| O6 | 5,079.4 | 9,445.7 | (9,445.7) | 0 | (12,329.6) | 7,250.1 | 0 |

SBC is already included in expense. Acquisitions, dividends and buybacks are not separate forecast flows. Shares remain fixed, and no buyback accretion is assumed.

## Terminal economics and valuation

Terminal growth is below the approximately 4% nominal long-run economic anchor implied by the Federal Reserve’s 2.0% longer-run real GDP and 2.0% PCE inflation medians. [Federal Reserve, *September 2026 Summary of Economic Projections*, Table 1](https://www.federalreserve.gov/monetarypolicy/fomcprojtabl20260916.htm). CBO likewise expects PCE inflation to settle around 2% by 2030. [CBO, *The Budget and Economic Outlook: 2026 to 2036*, economic outlook](https://www.cbo.gov/publication/62105).

Terminal cash is period-11 cash, valued at the end of period 10:

| ID | `g` | Revenue 11 | Common margin | D&A | Capex | WC | Net investment | Borrowing | Owner cash | Reinvestment rate | `g/reinvestment` | BS incremental return |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| O1 | 3.75% | 336,776.9 | 30.80% | 13,807.9 | 13,807.9 | 0 | 52,043.5 | 30,603.0 | 82,284.3 | 20.67% | 18.14% | 17.68% |
| O2 | 3.50% | 292,494.0 | 28.90% | 11,992.3 | 11,992.3 | 0 | 44,203.7 | 25,993.0 | 66,333.2 | 21.54% | 16.25% | 15.92% |
| O3 | 3.25% | 268,547.1 | 25.42% | 11,010.4 | 11,010.4 | 0 | 43,924.8 | 25,829.0 | 50,171.8 | 26.51% | 12.26% | 12.08% |
| O4 | 2.50% | 229,004.1 | 23.96% | 9,389.2 | 9,389.2 | 0 | 26,247.2 | 15,434.1 | 44,048.0 | 19.71% | 12.68% | 12.64% |
| O5 | 3.00% | 228,066.3 | 26.12% | 9,350.7 | 9,350.7 | 0 | 35,500.7 | 20,875.4 | 44,952.8 | 24.55% | 12.22% | 12.10% |
| O6 | 3.00% | 245,087.4 | 28.30% | 10,048.6 | 10,048.6 | 0 | 33,399.2 | 19,639.6 | 55,592.3 | 19.84% | 15.12% | 14.93% |

All operating outcomes have terminal returns above `r`. The support is limited to structural moats identified in research:

- O1 and O2: the whole-company structural funding advantage and full-stack regulated infrastructure, CIB payments/custody switching costs, CCB branch-plus-digital distribution, and AWM integrated-client switching costs.
- O3: the same customer and funding barriers survive, but higher capital intensity reduces returns.
- O4: CCB distribution is explicitly eroded; only regulated infrastructure, institutional switching costs and remaining operating balances support the residual premium.
- O5: the terminal return assumes remediation succeeds and regulatory permissions remain in force. Failure to cure transfers the path to O7.
- O6: the terminal return assumes credit losses do not destroy the installed franchise, consistent with the supervisory severe test retaining capital above minimums.

No time-boxed moat supports terminal returns. Apple Card, AI spending, market share, scale and management quality are not treated as terminal moats.

Valuation summary:

| ID | Explicit PV | Terminal PV | Equity value | Per share | Net borrowing = 0 | `r − 100bp` | `r + 100bp` | Period-5 terminal ratios held |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
| O1 | 382,445.4 | 568,356.3 | 950,801.6 | **357.44** | 212.09 | 433.75 | 303.62 | 361.78 |
| O2 | 347,498.9 | 439,276.3 | 786,775.2 | **295.78** | 183.05 | 353.59 | 254.31 | 299.62 |
| O3 | 253,878.4 | 319,087.7 | 572,966.1 | **215.40** | 91.57 | 256.22 | 185.76 | 217.54 |
| O4 | 262,904.3 | 250,380.7 | 513,285.0 | **192.96** | 142.27 | 223.46 | 169.98 | 185.26 |
| O5 | 181,550.0 | 275,000.1 | 456,550.1 | **171.63** | 86.56 | 205.67 | 146.70 | 157.06 |
| O6 | 200,427.9 | 340,087.5 | 540,515.4 | **203.20** | 132.73 | 245.27 | 172.39 | 197.47 |
| O7 | 0 | 0 | 0 | **0.00** | 0.00 | 0.00 | 0.00 | 0.00 |

The pre-fade sensitivity holds period-5 expense, provision, other-loss, tax, D&A/capex and debt-rate ratios in the terminal-year calculation while leaving the explicit period-10 revenue and stated terminal growth unchanged.

All operating values are positive before the common-equity floor, so the floor does not bind. It binds only at zero in O7. Excess assets are zero in every outcome, avoiding double-counting liquidity assets whose earnings already enter revenue.

## Assumption register

| Assumption | Definition and value | Outcomes | Evidence and uncertainty |
|---|---|---|---|
| Equity hurdle | 9.56% throughout | All | Treasury 5.15% plus Damodaran ERP 4.41%; no intermediate rounding |
| Revenue base | Normalized GAAP revenue $198,588m | O1–O6 | TTM filing bridge less identified revenue one-offs |
| Segment base | CCB 80,407; CIB 90,078; AWM 26,650; Corporate 4,532 | O1–O6 | Filing segment tables; Corporate and CIB adjusted only for identified gains/losses |
| Expense/provision paths | Exact annual ratios above | O1–O6 | TTM normalized expense/provision, segment history, Fed stress evidence and outcome mechanisms; judgments beyond filed guidance |
| Other stress losses | O5 6%→0%; O6 13%/16.5%/10%/3%/1%→0% | O5–O6 | Represents legal/remediation or trading/counterparty losses not captured by loan provisions; judgment |
| D&A | 4.90% fading to 4.10% of revenue | O1–O6 | Five-year reported range 4.47%–6.52% |
| Capex | Equals D&A | O1–O6 | Capex is not separately disclosed; maintenance proxy, judgment |
| Working capital | Zero | O1–O6 | Industrial working capital is not meaningful for a bank; bank balances enter operating assets/funding |
| Other reinvestment | Annual change in invested capital | O1–O6 | Captures capital required for loans, securities, trading and other balance-sheet growth |
| `L` | 58.802788% | O1–O6 | 9/30/26 debt divided by debt plus stockholders’ equity |
| Operating funded share | 82.247687% of opening assets | O1–O6 | Deposits, repos, trading, other liabilities and asset-linked VIE funding |
| Net borrowing | `L × other reinvestment`, at period end | O1–O6 | Same share because no primary evidence supports a different lender share in a surviving outcome |
| Debt rate | 4.00%→5.25% | O1–O6 | TTM interest/debt, filed 4.75% modified rate and current Treasury yield; terminal spread/mix is judgment |
| Tax | 23.5%; O5 initially 24%; O6 20%→23.5% | O1–O6 | Recent reported rates were 22.3% YTD and 24.0% quarterly; stress recognition is judgment |
| SBC | 2.05%→1.97% of revenue | O1–O6 | TTM 2.04% and 2023–2025 approximately 1.97%–1.98%; remains an expense |
| Shares | 2,660.009509m, fixed | All | 2,655.609509m cover shares plus 4.4m treasury-stock-method dilution |
| Excess assets | Zero | All | Entire liquidity pool treated as operational; judgment |
| Terminal growth | 2.5%–3.75% | O1–O6 | Below approximately 4% nominal long-run macro anchor |
| O7 recovery | Zero | O7 | Labeled judgment given the outcome’s resolution trigger |

No model evidence contradicted the Weigh-stage outcomes or probabilities, so neither changes. There were no earlier per-share outcome values to revise; this stage establishes them for the first time.

The probability-weighted scenario value is:

`23%×357.44 + 50%×295.78 + 10%×215.40 + 7.5%×192.96 + 2%×171.63 + 7%×203.20 + 0.5%×0 = $283.77/share.`

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | Scale Compounding | 23.0% | $357.44 |
| O2 | Franchise Durability | 50.0% | $295.78 |
| O3 | Capital Constraint | 10.0% | $215.40 |
| O4 | Distribution Erosion | 7.5% | $192.96 |
| O5 | Controls Constraint | 2.0% | $171.63 |
| O6 | Credit Impairment | 7.0% | $203.20 |
| O7 | Resolution Event | 0.5% | $0.00 |
| **Weighted scenario value** |  | **100.0%** | **$283.77** |