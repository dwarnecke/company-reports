# AUR research baseline

**Valuation date:** October 29, 2026 (`Get-Date`: 2026-10-29 18:54:48 -05:00).  
**Security:** Aurora Innovation, Inc. Class A common stock, $0.00001 par value, Nasdaq Stock Market LLC, ticker AUR. AUROW is a separate warrant; Class B is not listed under AUR. [R1]

Dollar amounts are $ millions and shares are millions unless stated otherwise. Facts, derived amounts and judgments are labeled. The filing floor covers FY2021–FY2025 and the latest September 30, 2026 interim filing. No market quote, analyst estimate, target or reverse DCF was used.

## Core findings

- Aurora launched driverless commercial freight in April 2025. TTM revenue is $7, operating loss $1,005 and mechanical owner cash negative $984. Historical 2021–22 revenue was Toyota collaboration revenue; 2023–24 revenue was nil. [R1–R6] **Facts and derived amounts.**
- The operating drivers are revenue-producing trucks, paid loaded miles/utilization, price per mile, ODD/route and customer-site coverage, customer conversion, hardware/OEM production and direct terminal/support/insurance cost. Paid miles, empty miles, realized price, per-truck hardware cost and intervention cost are not disclosed. [R1, R2, R7]
- No structural moat is evidenced. Current IP, exclusive AUMOVIO work, OEM integration and Uber data are outcome-dependent; no item supports terminal excess returns beyond period 10 today. [R2]
- Unrestricted cash and marketable investments were $1,034. A $500 minimum operating balance is a judgment, leaving $534 excess assets. Restricted cash of $17 is excluded. [R1, R7]
- The common-equity hurdle is 9.18%: 4.98% Treasury 10-year nominal par yield plus 4.20% Damodaran implied U.S. ERP. [R9, R10]

## Reproduced calculations

PowerShell decimal arithmetic returned `1 / 4 = 0.25` and:

```text
Revenue TTM             = 3 + 6 - 2                    = 7
Net income TTM          = -816 + (-727) - (-610)       = -933
D&A TTM                 = 30 + 18 - 17                 = 31
Capex TTM               = 31 + 92 - 23                 = 100
FY2025 WC investment    = -[(-9 assets) + 67 liab.]    = -58
9M2026 WC investment    = -[(-2) + 2]                  = 0
9M2025 WC investment    = -[(-6) + 46]                 = -40
WC investment TTM       = -58 + 0 - (-40)              = -18
Mechanical owner cash   = -933 + 31 - 100 - (-18)      = -984
Liquid assets            = 141 + 893                    = 1,034
Excess assets            = 1,034 - 500                  = 534
Economic shares          = 1,730.329427 + 290.118430    = 2,020.447857
Diluted planning shares  = 2,020.447857 + 109 + 77 + 5 = 2,211.447857
Hurdle r                 = 0.0498 + 0.0420              = 0.0918
```

Working-capital investment is the negative of changes in other current/non-current assets plus other current/non-current liabilities. Operating-lease changes are excluded to avoid counting lease liabilities twice. Negative investment is a cash release. The owner-cash result is mechanical, not normalized: reported common net income + D&A - capex - WC investment. SBC remains an expense and is not added back.

## Source register

Sources were retrieved October 29, 2026, 18:40–18:54 CDT.

- **[R1] SEC, Aurora Innovation, Inc., Form 10-Q for September 30, 2026**, [filing](https://www.sec.gov/Archives/edgar/data/1828108/000182810826000094/aur-20260930.htm). Cover p. 1; statements pp. 4–9; Notes pp. 11–17; MD&A pp. 18–24. **Primary.**
- **[R2] SEC, Aurora Innovation, Inc., Form 10-K for December 31, 2025**, [filing](https://www.sec.gov/Archives/edgar/data/1828108/000182810826000016/aur-20251231.htm). Business pp. 1–12; Risk Factors pp. 15–47; MD&A pp. 48–55; statements/notes pp. 59–98. **Primary.**
- **[R3] SEC, Aurora Form 10-K for FY2024**, [filing](https://www.sec.gov/Archives/edgar/data/1828108/000182810825000028/aur-20241231.htm), statements pp. 62–80. **Primary.**
- **[R4] SEC, Aurora Form 10-K for FY2023**, [filing](https://www.sec.gov/Archives/edgar/data/1828108/000182810824000028/aur-20231231.htm), statements beginning p. 62. **Primary.**
- **[R5] SEC, Aurora Form 10-K for FY2022**, [filing](https://www.sec.gov/Archives/edgar/data/1828108/000182810823000020/aur-20221231.htm), statements/notes pp. 58–72. **Primary.**
- **[R6] SEC, Aurora Form 10-K for FY2021**, [filing](https://www.sec.gov/Archives/edgar/data/1828108/000162828022005886/aur-20211231.htm), statements beginning p. 64. **Primary.**
- **[R7] Aurora Innovation, “Q3 2026 Shareholder Letter,” October 28, 2026**, [PDF](https://ir.aurora.tech/_assets/_fa2a8c5b630769cd57096fbc762abf9c/aurora/db/956/10062/shareholder_letter/26Q3_Shareholder_Letter.pdf), pp. 2–16. **Primary company document.**
- **[R8] FMCSA, Aurora warning-device exemption, Docket FMCSA-2026-0958**, [record](https://www.fmcsa.dot.gov/safety/carrier-safety/grant-application-exemption-aurora-operations-inc), summary and terms. **Primary regulator record.**
- **[R9] U.S. Treasury, “Daily Treasury Par Yield Curve Rates,”** [2026 table](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value=2026&type=daily_treasury_yield_curve), October 29 row/10-year column. **Primary government data.**
- **[R10] Aswath Damodaran, NYU Stern, “Implied Equity Risk Premiums—United States,”** [current-data table](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm), October 1, 2026 trailing-12-month adjusted-payout series. **Policy-specified primary author dataset.**
- **[R11] Bleecker Street Research, “Aurora Innovation: Aggressive Targets, Undisclosed Challenges,”** [report](https://www.bleeckerstreetresearch.com/research/aurora-innovation-aur), named sections and short disclosure. **Outside lead; unidentified-source claims unverified.**
- **[R12] FreightWaves, “Aurora Q2 earnings: Driverless truck rates split by business model,”** [article](https://www.freightwaves.com/news/aurora-q2-earnings-driverless-truck-rates), pricing/hardware sections. **Trade-press lead.**
- **[R13] Glassdoor, “Aurora Innovation Reviews,”** [summary](https://www.glassdoor.com/Reviews/Aurora-Innovation-Reviews-E1834014.htm), aggregate ratings/recent excerpts. **Anonymous outside lead.**

## Baseline

| Line | Latest fiscal year (FY2025) | Current YTD (9M2026) | Prior-year YTD (9M2025) | TTM |
|---|---:|---:|---:|---:|
| Revenue | 3 [R2] | 6 [R1] | 2 [R1] | **7 derived** |
| Net income attributable to common / loss | (816) [R2] | (727) [R1] | (610) [R1] | **(933) derived** |
| D&A | 30 [R2] | 18 [R1] | 17 [R1] | **31 derived** |
| Capex | 31 [R2] | 92 [R1] | 23 [R1] | **100 derived** |
| WC investment; positive = use | (58) derived [R2] | 0 derived [R1] | (40) derived [R1] | **(18) derived** |

TTM cost of revenue is $27, R&D $803, SG&A $182, operating loss $1,005 and SBC $208, all derived as FY2025 + 9M2026 - 9M2025. [R1, R2] The segment note reports 9M2026 cost of revenue $20 while the face statement reports $21; the baseline uses the face statement.

## Moats

| Item | Bucket | Benefit | Barrier | End condition | Durability class |
|---|---|---|---|---|---|
| Issued Aurora Driver/FirstLight patents and trade secrets | Protected IP | Prospective differentiated performance, retained demand or pricing | Issued patents inside a combined 2,000+ awarded/pending portfolio and confidentiality controls; pending applications are excluded | Expiry, invalidation, design-around, leakage or substitution; issued count/expiry are undisclosed | **Outcome-dependent** |
| Exclusive AUMOVIO/Continental industrialization | Cornered resource | Prospective lower hardware/lifecycle cost and faster scale | Executed exclusive co-development/HaaS relationship for hardware and fallback | Termination, non-performance or equivalent rival Tier-1 supply | **Outcome-dependent** |
| Volvo/PACCAR co-development | Distribution and ecosystem control | Prospective factory/dealer access and lower integration cost | Sunk co-engineering, safety validation and platform integration | Termination, multi-sourcing, in-house alternative or failure to reach definitive scale | **Outcome-dependent** |
| Uber freight-demand/economics access | Proprietary data/evidence base | Prospective route selection and utilization benefit | Contractual access to proprietary anonymized data | Partnership end, staleness, weak causal value or comparable rival data | **Outcome-dependent** |

No moat is structural. The principal erosion channels are rival imitation/substitution, OEM/supplier power, regulation, technology change and execution failure. No item currently supports return on new capital above `r` beyond period 10.

## Not moats

| Item | Reason | Where it enters |
|---|---|---|
| FirstLight range, Verifiable AI, common platform, claimed safety | Product merit unless protected by the IP row | Technical/adoption probability |
| Team, culture, management, R&D spending | Capability claim | Execution/funding probability |
| Virtual testing and Atlas maps | Capability claim without rival benchmark | Development cost and ODD probability |
| 500,000+ miles, 100% on-time claim, first launch | Head start/result mistaken for cause | Safety/adoption evidence |
| Driver shortage, large freight market | Market opportunity | Outcome demand ceiling |
| DaaS asset-light design | Business-model merit, not counter-positioning | Outcome revenue, capex and margin |
| Recurring per-mile revenue/retention | Intended result; binding term and switching evidence absent | Revenue-duration assumptions after contract evidence |
| Ten customers and 1,000 MOU trucks | Contingent/unproven; MOUs non-binding | Outcome probability, not backlog |
| Partnership breadth | Support rivals can obtain except classified mechanisms | Execution/distribution timing |
| FMCSA exemption | Support rivals can obtain; industry-available and expires October 7, 2031 [R8] | Regulatory risk |
| Scale, fleet, cost decline, throughput | Result/forecast mistaken for cause | Volume, capex and margin when achieved |
| Cash/investments | Cushion | Runway/dilution; excess counted once |
| Brand/trust | No measured premium or preference | Adoption/talent risk |
| Fleet-data network effect | No demonstrated user-to-user benefit rivals cannot reproduce | Nowhere until evidenced |
| NVIDIA, grants, capital markets, ordinary suppliers | Support rivals can obtain | Funding/component risk |

Outside work raised questions about mapping, sites, partner readiness, unit costs and funding. Primary evidence confirms production delay, partner/funding dependence and incomplete unit-economics disclosure, but not Bleecker’s stronger anonymous-source technical allegations. FreightWaves’ rate discussion repeats management figures rather than executed-contract economics. Anonymous employee reviews are execution leads only.

## Baseline inputs

### Five-year history

| Year | Revenue | Operating loss | Net loss | D&A | Capex | WC investment | SBC |
|---|---:|---:|---:|---:|---:|---:|---:|
| 2021 | 82 | (731) | (755) | 16 | 48 | 84 | 220 |
| 2022 | 68 | (1,852) | (1,723) | 22 | 15 | (37) | 156 |
| 2023 | 0 | (835) | (796) | 21 | 15 | (23) | 160 |
| 2024 | 0 | (786) | (748) | 21 | 34 | 25 | 144 |
| 2025 | 3 | (901) | (816) | 30 | 31 | (58) | 188 |
| TTM 9/30/26 | 7 | (1,005) | (933) | 31 | 100 | (18) | 208 |

Sources: [R1–R6]; WC is derived from cash-flow components. The 2022 loss includes a $1,114 goodwill impairment. 2021–22 revenue was collaboration revenue, not Aurora Freight.

| Period | Operating margin | Net margin | D&A/revenue | Capex/revenue | WC/revenue | SBC/revenue |
|---|---:|---:|---:|---:|---:|---:|
| 2021 | (891.5%) | (920.7%) | 19.5% | 58.5% | 102.4% | 268.3% |
| 2022 | (2,723.5%) | (2,533.8%) | 32.4% | 22.1% | (54.4%) | 229.4% |
| 2023 | N/M | N/M | N/M | N/M | N/M | N/M |
| 2024 | N/M | N/M | N/M | N/M | N/M | N/M |
| 2025 | (30,033.3%) | (27,200.0%) | 1,000.0% | 1,033.3% | (1,933.3%) | 6,266.7% |
| TTM | (14,357.1%) | (13,328.6%) | 442.9% | 1,428.6% | (257.1%) | 2,971.4% |

TTM commercial gross margin is negative 285.7%, derived from `(7 - 27) / 7`. Ratios are mechanically correct but unstable because revenue is de minimis. R&D/SG&A were 697/116 in 2021, 677/129 in 2022, 716/119 in 2023, 676/110 in 2024, 745/142 in 2025 and derived 803/182 TTM. [R1–R6]

### Segment, guidance and drivers

Aurora reports one segment, managed using consolidated net loss. 9M2026 segment data were revenue 6, direct cost 20, personnel 366, other operating expense 227, other segment items 120 and net loss 727. [R1]

October 28 management targets were approximately $9 2026 revenue, $250 Q4 cash use, 20 trucks/week by early December, more than 200 trucks by end-February 2027 and more than 1,000 trucks exiting 2027. Volvo planned more than 300 trucks in 2027 and full industrial production in 2028. [R7] These are company forecasts. The cut from prior $14–$16 revenue and the Roush material/component/testing delay are contrary evidence against a smooth ramp.

### Debt, excess assets and taxes

September 30 cash was $141 and short-term investments $893 ($518 Treasuries, $375 corporate notes). Restricted cash $17 is excluded. Funded debt was $0. Lease liabilities were $80 ($10 current, $70 long-term); derivative liability $23 was not funded debt. [R1]

The December 2025 lease schedule was 24 in 2026, 21 in 2027, 19 in 2028, 19 in 2029, 12 in 2030 and 19 thereafter: 114 gross less 30 imputed interest, carrying amount 84. [R2] The September 2026 carrying amount supersedes the total; no updated interim annual schedule was filed.

The $500 minimum operating balance is a **judgment** equal to two times guided Q4 cash use, reflecting early-scale volatility, no credit facility and liquid balances of $1,459 at FY2025 and $1,034 in September 2026. Excess assets are **$534 derived**. The $617 operating IPR&D intangible and restricted cash are not excess. Deferred tax assets receive no separate baseline value because Aurora had a full valuation allowance; federal/state NOLs were approximately $2,688/$3,142 and R&D credits $248/$63 at FY2025. [R2]

### Shares

October 21 outstanding shares were 1,730.329427 Class A plus 290.118430 Class B, or **2,020.447857 economic shares**. [R1] The conservative planning count is **2,211.447857**, adding 109 RSUs, 77 gross options and 5 earnout shares at September 30. Twelve public and nine private warrants are excluded because reported fair value was zero and they expire November 3, 2026. The count is not GAAP diluted weighted-average shares and may contain minor date overlap.

### Hurdle

```text
r = Treasury 10-year nominal par yield + implied U.S. ERP
  = 4.98% (0.0498) + 4.20% (0.0420)
  = 9.18% (0.0918)
```

Treasury’s newest observation was October 29, 2026; Damodaran’s monthly trailing-12-month adjusted-payout ERP was dated October 1, 2026. [R9, R10] The sum uses no intermediate rounding and no beta, debt spread, size or company-specific premium.
