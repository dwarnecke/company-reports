# CHTR research — common baseline

Saved as [research.md](C:/Users/Dylan/AppData/Local/Temp/claude/C--Users-Dylan-projects-agent-targets/88a136bc-2e9e-444b-bb74-7be4b69f0a1c/scratchpad/head/runs/CHTR-20261028T021547Z-3b73/research.md).

**Valuation date:** October 27, 2026. PowerShell returned `2026-10-27 21:15:55 -05:00`.

**Security:** Charter Communications, Inc., a Delaware corporation; **Class A Common Stock, $0.001 par value**, ticker **CHTR**, listed on the **Nasdaq Global Select Market**. This is distinct from CHTRP, Charter’s Series A preferred stock. The October 27, 2026 Form 8-K was the latest filing at the valuation time.

## Findings

- The latest GAAP statements cover legacy Charter through June 30, 2026. Charter then closed the Cox and Liberty Broadband transactions on August 19. The October 19 schedule supplies combined operating history, but no post-close balance sheet or cash-flow statement. The required TTM below therefore uses compatible SEC-filed legacy figures; the combined pro forma is kept separate. [2025 Form 10-K](https://www.sec.gov/Archives/edgar/data/1091667/000109166726000017/chtr-20251231.htm), [Q2 2026 Form 10-Q](https://www.sec.gov/Archives/edgar/data/1091667/000109166726000052/chtr-20260630.htm), [October 19 pro forma schedule](https://ir.charter.com/static-files/5f3a8bcb-435e-4a8a-8173-d7ad4631ba39).

- Filed legacy TTM revenue is **$54.396bn**. The prescribed owner-cash bridge before the unallocated “other, net” investing line is **$1.260bn**; conservatively treating the entire $633m TTM other-investing outflow as reinvestment gives **$627m**. Neither is normalized, and SBC is not added back.

- Combined-company pro forma TTM revenue is **$66.723bn**, adjusted EBITDA **$27.574bn**, D&A **$11.984bn**, and capex **$14.185bn**. Pro forma common net income of $1.083bn includes Cox’s $5.604bn 2025 franchise impairment and is not a normalized earnings base.

- Competitive erosion is already observable. Legacy H1 2026 revenue fell 1.4%; Internet revenue fell 2.3%, while mobile service revenue rose 17.0%. Pro forma Internet customers declined from 35.692m at 2024 year-end to 34.547m at June 2026.

- I find **no structural moat**. Local network density and the mobile-offload footprint are outcome-dependent advantages; business contracts create time-boxed lock-in. None currently supports a terminal return on new capital above the hurdle.

- A transaction roll-forward indicates approximately **$108.901bn** of notes, loans, net Cox debt and leases before the legacy EIP facility and unresolved Liberty debt repayment. Exact post-close debt, cash and maturity data await the Q3 Form 10-Q.

- The common-equity hurdle is **9.19%**.

## Evidence boundary

Audited financial statements reviewed span fiscal 2021–2025, using the 2025, 2024 and 2023 Forms 10-K, plus the June 2026 Form 10-Q. Subsequent transaction, financing and pro forma filings were reviewed through October 27.

Material missing inputs:

1. No post-close 10-Q exists yet; Q3 results are scheduled for November 6.
2. No combined 2026 revenue, EBITDA, net-income or capex guidance has been issued.
3. “Other, net” investing cash flows lack enough detail to separate recurring reinvestment from transactions and disposals.
4. MVNO and individual CBRS-license expiration dates are not disclosed in the filings reviewed.

Outside commentary was used only to identify topics. Trade coverage of Cox subscriber deterioration is verified by the company’s pro forma customer data. Employee and customer forum complaints remain unverified anecdotes and enter only as integration and churn risks. Analyst forecasts, price targets, ratings, market quotes and reverse-DCF logic were excluded.

## Baseline

All figures are $ millions. Positive working-capital investment is a use of cash; a negative figure is a release.

| Line | FY2025 | H1 2026 | H1 2025 | Trailing twelve months |
|---|---:|---:|---:|---:|
| Revenue | 54,774 | 27,123 | 27,501 | **54,396** |
| Net income attributable to Charter shareholders | 4,987 | 2,455 | 2,518 | **4,924** |
| D&A | 8,711 | 4,408 | 4,357 | **8,762** |
| Capex | 11,659 | 5,726 | 5,273 | **12,112** |
| Working-capital investment | 653 | **(250)** | 89 | **314** |

Working-capital calculations:

```text
FY2025:  416 AR + 517 prepaid/other - 280 AP/accrued/other = 653
H1 2026: 136 AR -   4 prepaid/other - 382 AP/accrued/other = (250)
H1 2025: 286 AR + 169 prepaid/other - 366 AP/accrued/other = 89
```

Sources: 2025 10-K, Statements of Operations and Cash Flows, pp. F-5/F-7; Q2 2026 10-Q, pp. 2 and 4.

## Moats

| Item | Bucket | Benefit | Barrier | End condition | Durability |
|---|---|---|---|---|---|
| Dense installed last-mile HFC/fiber network | Efficient scale and entry deterrence | Lower incremental connection and upgrade cost than greenfield construction | Installed backbone, local plant, rights-of-way, pole access and duplicate-construction cost | FTTH, fixed wireless or satellite reaches comparable economics; franchise/pole changes; upgrade failure; demand depletion | **Outcome-dependent** |
| Broadband/mobile offload footprint | Distribution and ecosystem control | Prospective lower mobile traffic cost and stronger bundled retention | Installed gateways and WiFi access points, 210 CBRS PALs, owned local network and current MVNO access | MVNO expiry/repricing, CBRS non-renewal, gateway attrition, rival converged networks or technology change | **Outcome-dependent** |
| Mid-market and large-business contracts | Switching costs and lock-in | Contracted recurring demand during the service term | Non-cancelable terms generally lasting 1–7 years, approximately three years weighted average | Contract expiry or renegotiation | **Time-boxed** |

There is no evidenced structural moat operating beyond year 10. Therefore no current moat supports terminal returns on new capital above 9.19%.

## Not moats

| Item | Reason | Where it enters |
|---|---|---|
| Spectrum brand and service commitments | No measured price premium or customer preference | Churn and execution probabilities |
| Gigabit service, symmetric-speed roadmap, Invincible WiFi | Product merit or contingent roadmap rivals can match | Growth, churn and capex |
| 70.3m passings and national scale | Result mistaken for cause | Underlying local density only |
| Installed customer base and mobile growth | Result mistaken for cause | Revenue starting point |
| Residential and small-business subscriptions | Recurring-revenue cushion; generally cancellable monthly | Cash-flow stability and churn |
| Franchises and pole access | Generally nonexclusive; access is available to rivals | Regulatory risk |
| Patents, trademarks and trade secrets | No specific protected benefit demonstrated | Legal risk |
| Programming agreements and Xumo | Contract access/product merit; supplier power remains | Video economics and reinvestment |
| Cox synergies | Contingent and unproven | Outcome margins and integration costs |
| Rural subsidies | Support rivals can obtain | Funding and line-extension capex |
| In-house workforce and digitization | Capability claim | Execution outcomes |
| Product breadth and recurring revenue | Cushion/diversification | Downside severity and funding |
| Verizon network access | Contractual support rivals may obtain | Mobile unit economics |
| Pricing increases | Result, not barrier; increases coexisted with losses | Price/churn forecasts |

## Owner-cash bridge

```text
PowerShell decimal test: 1.25 + 2.75 = 4.00

Revenue:       54,774 + 27,123 - 27,501 = 54,396
Common NI:      4,987 +  2,455 -  2,518 =  4,924
D&A:            8,711 +  4,408 -  4,357 =  8,762
Capex:         11,659 +  5,726 -  5,273 = 12,112
WC investment:    653 +   (250) -     89 =    314
SBC:               673 +    341 -    379 =    635

Owner cash before unallocated other investing:
4,924 + 8,762 - 12,112 - 314 = 1,260

TTM other investing outflow:
547 + 285 - 199 = 633

Conservative provisional owner cash:
1,260 - 633 = 627
```

The $1.260bn is the prescribed bridge before unidentified investing uses. The $627m version conservatively subtracts the whole reported other-investing line. H1 net income also includes a $239m gain on debt extinguishment, so normalization remains necessary.

## Five-year history

Raw values are sourced facts; ratios are derived.

| FY | Revenue | Growth | Operating margin | Common NI margin | D&A/revenue | Capex/revenue | Capex/D&A | WC investment/revenue | SBC/revenue |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 2021 | $51,682 | — | 20.37% | 9.01% | 18.08% | 14.77% | 81.70% | **(0.31%)** | 0.83% |
| 2022 | 54,022 | 4.53% | 22.14% | 9.36% | 16.48% | 17.36% | 105.31% | 0.73% | 0.87% |
| 2023 | 54,607 | 1.08% | 23.00% | 8.35% | 15.92% | 20.35% | 127.82% | 0.82% | 1.27% |
| 2024 | 55,085 | 0.88% | 23.81% | 9.23% | 15.74% | 20.46% | 129.93% | 1.90% | 1.18% |
| 2025 | 54,774 | **(0.56%)** | 23.57% | 9.10% | 15.90% | 21.29% | 133.84% | 1.19% | 1.23% |

| FY | Operating income | Common NI | D&A | Capex | WC investment | SBC |
|---|---:|---:|---:|---:|---:|---:|
| 2021 | $10,526 | $4,654 | $9,345 | $7,635 | **$(160)** | $430 |
| 2022 | 11,962 | 5,055 | 8,903 | 9,376 | 396 | 470 |
| 2023 | 12,559 | 4,557 | 8,696 | 11,115 | 447 | 692 |
| 2024 | 13,118 | 5,083 | 8,673 | 11,269 | 1,048 | 651 |
| 2025 | 12,908 | 4,987 | 8,711 | 11,659 | 653 | 673 |

Revenue growth slowed from 4.5% in 2022 to negative 0.6% in 2025 while capex rose from 14.8% to 21.3% of revenue.

FY2025 capex included:

- CPE: $2.260bn
- Scalable infrastructure: $1.536bn
- Upgrade/rebuild: $1.937bn
- Support capital: $1.986bn
- Subsidized rural extensions: $2.202bn
- Other line extensions: $1.738bn

Sources: [2023 Form 10-K](https://www.sec.gov/Archives/edgar/data/1091667/000109166724000028/chtr-20231231.htm), pp. F-5/F-7; 2025 Form 10-K, pp. 43–50 and F-5/F-7.

## Segment and operating drivers

Charter reports **one reportable segment** because the integrated network and products are managed using consolidated results.

| Revenue line | FY2025 | YoY | H1 2026 | YoY | Main driver |
|---|---:|---:|---:|---:|---|
| Internet | $23,765 | +1.7% | $11,628 | **(2.3%)** | 2025 price/mix gains; H1 2026 lower customers and rate |
| Mobile service | 3,762 | +22.0% | 2,147 | +17.0% | More average mobile lines |
| Connectivity | 27,527 | +4.1% | 13,775 | +0.3% | Mobile nearly offset Internet decline |
| Video | 13,703 | **(9.4%)** | 6,401 | **(9.4%)** | Customer loss, mix and streaming allocation |
| Voice | 1,350 | **(6.0%)** | 669 | **(4.7%)** | Customer loss partly offset by rate |
| Residential | 42,580 | **(1.0%)** | 20,845 | **(3.1%)** | Lower relationships, partly offset by mobile |
| Small business | 4,346 | **(0.7%)** | 2,194 | +0.4% | Relationships and revenue/customer |
| Mid-market and large business | 2,969 | +3.2% | 1,510 | +2.4% | Connectivity and managed services |
| Advertising | 1,468 | **(17.6%)** | 774 | +9.0% | Political-ad timing and demand |
| Other | 3,411 | +12.1% | 1,800 | +10.6% | Devices and other services |

| Operating measure | Dec. 2024 legacy | Dec. 2025 legacy | June 2026 legacy | June 2026 combined pro forma |
|---|---:|---:|---:|---:|
| Customer relationships | 32.214m | 31.846m | 31.499m | 36.929m |
| Internet customers | — | — | 29.388m | 34.547m |
| Mobile lines | — | — | 12.540m | 12.944m |
| Estimated passings | — | — | 58.981m | 70.313m |
| Relationship penetration | — | — | 53.4% | **52.52% derived** |

Legacy Q2 changes were `(184,000)` relationships, `(172,000)` Internet customers and `+406,000` mobile lines. Pro forma Internet customers declined from 35.692m at December 2024 to 35.026m at December 2025 and 34.547m at June 2026.

## Current guidance

| Item | Latest company statement | Classification |
|---|---|---|
| FY2026 legacy capex | Approximately **$11.4bn**, excluding Cox | Sourced guidance; not combined |
| Network evolution | Completion expected in **2027** | Sourced timing |
| Combined leverage | Target approximately **3.5× adjusted EBITDA** | Management target |
| Cox service integration | Spectrum workforce model and U.S. customer service over **18 months** | Company commitment |
| Revenue/EBITDA/net income | No combined quantitative 2026 guidance | Missing |
| Next results | Q3 webcast scheduled **November 6, 2026** | Post-valuation reporting date |

## Combined pro forma reference

```text
Revenue:
67,359 + (16,669 + 16,546) - (16,932 + 16,919) = 66,723

Adjusted EBITDA:
27,972 + (7,021 + 6,702) - (7,096 + 7,025) = 27,574

D&A:
12,043 + (2,989 + 2,975) - (3,014 + 3,009) = 11,984

Capex:
13,906 + (3,318 + 3,371) - (2,900 + 3,510) = 14,185

Common NI:
1,096 + (1,027 + 1,047) - (1,023 + 1,064) = 1,083
```

A combined owner-cash bridge cannot yet be completed because the trending schedule lacks combined working-capital and other-reinvestment detail.

## Balance sheet, debt and maturities

At June 30, 2026:

- Cash: $509m
- Restricted cash: $90m
- Debt principal: $93.845bn
- Debt carrying value: $93.959bn
- Debt fair value: $83.550bn
- EIP financing facility: $1.596bn
- Deferred-payment financing: $1.155bn
- Supply-chain-finance obligations: $725m
- Weighted-average debt cost: 5.2%
- Weighted-average life: 11.7 years
- Fixed-rate share: 87%
- Maturing beyond 2028: 93%

The following maturity schedule is derived from Charter’s [Q2 debt schedule](https://ir.charter.com/static-files/7f219f5e-cb74-4584-89a2-7863ea6b0725), pp. 1–5, and sums to $93.845bn.

| Stated final maturity | Principal ($bn) |
|---|---:|
| 2027 | 1.000 |
| 2028 | 5.150 |
| 2029 | 7.000 |
| 2030 | 15.391 |
| 2031 | 8.956 |
| 2032 | 4.941 |
| 2033 | 5.317 |
| 2034 | 4.251 |
| 2035 | 3.250 |
| 2036–2040 | 7.750 |
| 2041–2045 | 9.577 |
| 2046–2050 | 8.412 |
| 2051–2055 | 7.200 |
| 2056–2060 | — |
| 2061–2063 | 5.650 |
| **Total** | **93.845** |

Known post-close roll-forward:

```text
June Charter principal debt                          93.845000
Old notes exchanged/retired                         (5.499089)
New 2038 and 2041 notes                              3.405501
New 2032/2034/2036/2056 notes                        4.750000
Approximate Cox net debt and finance leases         12.400000
                                                   -----------
Transaction-adjusted estimate                      108.901412

Legacy EIP facility, if unchanged                    1.596000
                                                   -----------
Indicative funded/financing claims                 110.497412
```

This estimate is not a filed balance. It excludes the deferred-payment program, may omit post-June financing movements, and excludes the $840m Liberty debt if it had not yet been repaid.

The last standalone Cox schedule listed debt excluding finance leases of $1.000bn due in 2026, $1.000bn in 2027, $1.139bn in 2028, zero in 2029, $750m in 2030 and $7.960bn thereafter. Closing and refinancing activity makes this schedule stale.

Other senior claims:

- Cox holds 33,586,045 Charter Holdings common units.
- Cox holds $6.0bn liquidation preference of 6.875% convertible preferred units, convertible into approximately 12.6m common units. The annual coupon is **$412.5m**.
- CHTRP comprises 7,183,812 shares with $25 liquidation preference, 7% dividend and mandatory redemption on March 9, 2039: **$179.595m** liquidation preference and **$12.572m** annual dividend.

The preferred claim or converted units must be counted, never both.

## Excess assets

Legacy unrestricted cash was $459m at December 2024, $477m at December 2025 and $509m at June 2026.

- **Minimum legacy operating cash: $500m judgment.**
- **June legacy excess cash: $9m derived.**
- Cox was required to deliver at least $100m operating cash.
- **Combined minimum operating cash: $600m judgment.**
- Current combined excess cash is unknown and is not credited until a post-close balance sheet is filed.
- Restricted cash is excluded.
- The $597m December 2025 investments balance was mainly the operating Xumo joint venture and is not an excess asset.
- Spectrum licenses, franchises and network plant are operating assets.
- Subsidiary distribution restrictions prevent treating trapped subsidiary assets as freely available parent cash.

## Shares

The June cover showed 119,277,492 Class A shares and one Class B share. The official share schedule added 1,128,962 RSUs and 3,251 option-equivalent shares:

```text
June actual diluted CHTR shares:
119.277493m + 1.132213m = 120.409706m

Post-Liberty best-supported estimate:
120.409706m - approximately 4.700m = approximately 115.710m
```

The **~115.7m** count is the best-supported diluted CHTR denominator at the valuation date when cash flow is already attributable to Charter common shareholders after noncontrolling interests.

For a consolidated pre-NCI model, the alternative economic count is:

```text
June fully diluted, as-exchanged         135.920989m
Liberty net reduction                     (4.700000m)
Cox common units                           33.600000m
Cox preferred as-converted                 12.600000m
                                         ------------
Economic as-exchanged/as-converted        177.420989m
```

The two denominators cannot be mixed.

## Hurdle and identified security

The newest official Treasury observation was the **October 27, 2026 nominal 10-year par yield of 4.99%**. Damodaran’s newest monthly trailing-12-month adjusted-payout implied U.S. ERP was **4.20% as of October 1, 2026**. [U.S. Treasury daily table](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value_month=202610&type=daily_treasury_yield_curve), [Damodaran ERP data](https://pages.stern.nyu.edu/adamodar/New_Home_Page/home.htm).

```text
treasury_10y_decimal = 0.0499
implied_erp_decimal  = 0.0420

r = 0.0499 + 0.0420
  = 0.0919
  = 9.19%
```

PowerShell `[decimal]` arithmetic produced `0.0919` without intermediate rounding. No beta, size premium, company spread or other term is included.

The valued security is **Charter Communications, Inc. Class A Common Stock, $0.001 par value, ticker CHTR, Nasdaq Global Select Market**.