# AUR forward model

**Valuation date:** October 29, 2026. **Security:** Aurora Innovation, Inc. Class A common stock, Nasdaq, ticker AUR. **Units:** $ millions except per-share values, truck counts, percentages, and dates.

The four Weigh outcomes and their probabilities are unchanged: O1 OEM Platform 44%, O2 Corridor Hybrid 23%, O3 Solvent Retreat 23%, and O4 Funding Failure 10%. No new primary evidence contradicts an outcome or probability. Representative-path values are **$5.67, $0, $0, and $0 per share**, respectively. The probability-weighted scenario value is **$2.49 per share**. No market quote, consensus estimate, analyst valuation, or reverse DCF is used.

The important finding is financing. Even O1 needs $3,535.5 of nominal owner funding through P4 before owner cash turns positive in P5; O2 needs $3,150.5 and reaches only $1.0 of P10 owner cash. Per policy, shortfalls are funded at the 9.18% hurdle without changing shares and are valued as negative owner cash. Actual financing would probably dilute shareholders. [M1, M4, M5]

## Timing and accounting treatment

Periods are twelve months from the valuation date. The latest balance sheet is September 30, 2026, 29 days before valuation.

| Period | End date | Period | End date |
|---|---|---|---|
| P1 | 2027-10-29 | P6 | 2032-10-29 |
| P2 | 2028-10-29 | P7 | 2033-10-29 |
| P3 | 2029-10-29 | P8 | 2034-10-29 |
| P4 | 2030-10-29 | P9 | 2035-10-29 |
| P5 | 2031-10-29 | P10 | 2036-10-29 |

Management guided to approximately $250 of Q4 cash use. With no daily disclosure, the model makes the labeled judgment that burn was even through the 92-day quarter:

```text
Elapsed October cash use = $250 × 29 / 92 = $78.8043478261
Future Q4 cash use        = $250 × 63 / 92 = $171.1956521739
9/30 excess assets        = $1,034 - $500 = $534
10/29 excess assets       = $534 - $78.8043478261 = $455.1956521739
```

The elapsed $78.804 is removed from excess assets and not forecast again. P1 contains the 63 remaining days of 2026 plus 302 days of 2027. The $455.196 adjusted excess asset is added once at time zero, and its investment income is excluded. Restricted cash remains excluded. The missing item is an October 29 cash balance. [M1, M5]

Aurora reports one segment. TaaS and DaaS are modeled as revenue drivers within it, not accounting segments. Pretax income equals operating income because excess-cash income is removed, funded debt and interest are zero, and nonrecurring derivative remeasurement is forecast at zero. SBC remains inside R&D/SG&A and net income and is never added back. Lease costs remain in operating expenses; lease liabilities are not deducted again. [M1, M2]

The owner-cash bridge is:

```text
Net income attributable to common
+ D&A
- capex
- working-capital investment
- other identified reinvestment (zero here)
= owner cash flow
```

## Primary source register

Sources were retrieved October 29, 2026. Model-specific rechecks occurred through 20:35 CDT.

- **[M1] SEC, Aurora Innovation, Inc., Form 10-Q for the quarter ended September 30, 2026, filed October 28, 2026**, [filing](https://www.sec.gov/Archives/edgar/data/1828108/000182810826000094/aur-20260930.htm). Locators: statements pp. 4–9; Notes 2, 6, 7, and 9 pp. 11–17; MD&A pp. 18–24. Balance sheet, nine-month results, capex, D&A, SBC, liquidity, NOL context, and shares. **Primary.** Retrieved 18:54 CDT.
- **[M2] SEC, Aurora Innovation, Inc., Form 10-K for the year ended December 31, 2025**, [filing](https://www.sec.gov/Archives/edgar/data/1828108/000182810826000016/aur-20251231.htm). Locators: Business pp. 1–12; Risk Factors pp. 15–47; MD&A pp. 48–55; financial statements and Notes 2, 4, 6, 7, 10, and 13–15 pp. 59–98. Five-year cost base, leases, NOLs, valuation allowance, and business model. **Primary.** Retrieved 18:51 CDT.
- **[M3] SEC, Aurora Innovation, Inc., Form 10-Q for the quarter ended June 30, 2026**, [filing](https://www.sec.gov/Archives/edgar/data/1828108/000182810826000077/aur-20260630.htm). Locators: operations lines 208–239; balance sheet lines 160–197; cash flow lines 349–394; PP&E Note 9 lines 651–667; MD&A lines 784–865. Used with M1 to derive Q3-only figures and September PP&E. **Primary.** Rechecked 20:35 CDT.
- **[M4] SEC, Aurora Innovation, Inc., September 23, 2026 Form 8-K, Exhibit 99.2, “2026 Analyst & Investor Day,”** [exhibit](https://www.sec.gov/Archives/edgar/data/1828108/000182810826000082/auroraanalystinvestorday.htm). Locators: slides 16–18, 22–24, and 28–45. TaaS/DaaS price and mileage, fleet, margin, capex, and financial targets. **Primary company filing; targets are forward statements.** Retrieved 19:04 CDT.
- **[M5] Aurora Innovation, “Third Quarter 2026 Shareholder Letter,” furnished with the October 28, 2026 Form 8-K**, [PDF](https://ir.aurora.tech/_assets/_fa2a8c5b630769cd57096fbc762abf9c/aurora/db/956/10062/shareholder_letter/26Q3_Shareholder_Letter.pdf). Locators: commercial and production pp. 4–9; outlook pp. 10–13. Revised $9 revenue, $250 Q4 cash use, production delay, 200-truck timing, and 2027 targets. **Primary company filing.** Retrieved 18:54 CDT.
- **[M6] Aurora/Charger and Aurora/Hirschbach customer announcements**, [Charger](https://ir.aurora.tech/news-events/press-releases/detail/154/charger-logistics-and-aurora-to-begin-scaling-autonomous-fleet-to-500-trucks) and [Hirschbach](https://ir.aurora.tech/news-events/press-releases/detail/136/leading-carrier-selects-aurora-to-scale-autonomous-fleet-to-500-trucks). Locators: deployment descriptions and cautionary statements identifying non-binding MOUs. **Primary company/customer announcements.** Retrieved 19:18 CDT.
- **[M7] Volvo Group and AUMOVIO/Continental partner evidence**, [Volvo/DSV](https://www.volvogroup.com/en/news-and-media/news/2026/may/volvo-autonomous-solutions-and-dsv-announce-autonomous-freight-operations.html), [Continental design milestone](https://www.continental.com/en/press/press-releases/20240105-aurora-milestone/), and [AUMOVIO H1 2026](https://www.aumovio.com/en/company/press/press-releases/20260806-h1.html). Locators: commercial operation, 2027 production path, and continuing Aurora work. **Primary partner evidence.** Retrieved 19:08 CDT.

## Reproduced quarterly and opening-balance calculations

M1’s nine-month figures less M3’s first-half figures produce Q3-only revenue $3, cost of revenue $8, net loss $234, D&A $6, capex $36, and owner cash negative $248. The working-capital release is $16: nine-month investment $0 less first-half investment $16. Annualized Q3 revenue, D&A, capex, and owner cash are therefore $12, $24, $144, and negative $992; Q3 gross margin is `(3 - 8) / 3 = -166.7%`. These are **derived**, not guidance.

Opening modeled PP&E is **$194 derived**: June PP&E $164 plus Q3 capex `$92 - $56 = $36` less Q3 D&A `$18 - $12 = $6`. Opening operating NWC is **negative $59 derived** from December other current assets $41 less other current liabilities $100, rolled by the nine-month net WC change of zero. The operating balance sheet also carries the $500 minimum-cash judgment and $617 acquisition-related intangible. [M1–M3]

## Assumption register

| ID | Definition and units | Period/value | Outcomes | Evidence and uncertainty |
|---|---|---|---|---|
| A1 | TaaS revenue per average active truck, $m/year | `200,000 miles × $2 = $0.400m` | O1–O4 while operating | M4 management assumptions. Realized loaded miles and price are undisclosed. **Judgment to use stated mature utilization.** |
| A2 | DaaS revenue per average active truck, $m/year | `250,000 × $0.85 = $0.2125m` | O1–O4 while operating | M4 management assumptions, not executed-contract economics. M6 MOUs are non-binding. |
| A3 | Average active trucks | O1: TaaS 300→50, DaaS 224→45,200; O2: TaaS 300→500, DaaS 224→400; O3/O4 contract to zero | P1–P10 | Representative paths constrained by M4/M5 targets and the Weigh partition. Counts are **judgments**, not backlog. |
| A4 | Gross margin | O1 0% P1, peaks 57% P6, fades to 50% P10; O2 0%→35%→32%; O3 −20%/−50%; O4 −50% | Outcome-specific | TTM was −285.7%; management targeted breakeven near 500 trucks and 60% at scale. Unit costs are undisclosed; forecasts are **judgments**. [M1, M4] |
| A5 | R&D and SG&A, $m | O1 $850/$200 P1 to $1,400/$700 P10; O2 cuts to $65/$25; exit paths cut to zero | All | TTM $803/$182 and FY2021–25 history from M1/M2. O2 requires extreme cost removal. |
| A6 | SBC, $m, memo included in expenses | O1 $220→$220; O2 $220→$45; O3 $180→0; O4 $180 then zero | All | TTM $208; September unrecognized awards remain material. **Judgment** on vesting/new grants. Never added back. [M1] |
| A7 | Capex and D&A, $m | O1 $178/$40 P1, capex peaks $450 and fades to $245/$130 P10; O2 $178/$40→$22.1/$22; exit paths stop | All | Q3 annualized $144/$24; 2027 capex target about $185; PP&E starts at $194. Forward depreciation and capital needs are **judgments**. [M1, M3, M4] |
| A8 | WC investment | 3% of revenue change O1; 2% O2; zero O3/O4 | P1–P10 | Historical WC was noisy: $84, −$37, −$23, $25, −$58, and TTM −$18. Rates are **judgments**. [M1, M2] |
| A9 | Federal cash tax | 21% statutory; NOL deduction capped at 80% of positive pretax income | All | Starting federal NOL about $2,688 with full valuation allowance. State NOLs and credits excluded; Section 382 availability unresolved. [M2] |
| A10 | Financing | No net borrowing; negative owner cash funded at 9.18%, no new shares | O1–O3; O4 stops at failure | Policy assumption contradicts M1’s stated need for capital and likely real dilution. |
| A11 | Operating balance sheet | Cash $500; PP&E $194; NWC −$59; intangible $617 | Opening | Cash is a minimum judgment; other balances derived above. |
| A12 | O1 terminal | `g=0.50%`; P10 ratios; RONIC exactly 9.18% | After P10 | No structural moat supports RONIC above `r`. P10 growth is 2.50%. |
| A13 | O2 terminal | `g=0.25%`; P10 ratios; RONIC exactly 9.18% | After P10 | No terminal moat; P10 growth is 0.75%. NOL makes terminal cash tax 4.2%. |
| A14 | O3 recovery | $500 cash + 25% of $259 PP&E + 15% of $617 intangible = $657.30 | P3 | **Judgment.** No disclosed bids or appraisals support the percentages. |
| A15 | O4 common recovery | $0 | P1 event | **Judgment.** Missing claims data preclude a supported positive common recovery. |
| A16 | Shares and discount rate | 2,211.447857m shares; `r=9.18%` | All | October 21: 1,730.329427m Class A + 290.118430m Class B, plus September 30 RSUs 109m, gross options 77m, and earnout shares 5m. Warrants with zero reported fair value and November 3 expiry are excluded. The count may contain minor date overlap and is held constant. [M1] |

## Period-1 comparison

The O1/O2 comparator is **$167.5338 P1 revenue**, derived as `$3 future Q4 revenue × 63/92 + $200 FY2027 target × 302/365`. The capex comparator is **$177.7207**, derived as `$36 Q3 capex × 63/92 + $185 FY2027 target × 302/365`. No announcement supplies binding price, minimum miles, or signed truck volume; M6 remains non-binding.

### O1 OEM Platform — P1

| Line | Outcome | Guidance | Latest-quarter annualized run rate | P1 target or signed contract |
|---|---:|---|---:|---|
| Revenue | 167.6 | FY2026 about $9; residual Q4 $3 | 12.0 | Derived target 167.5; >1,000 exit-2027 trucks; no binding contract |
| Gross margin | 0.0% | None | −166.7% | Gross breakeven during H1 2027 near 500 trucks |
| Capex | 178.0 | None | 144.0 | FY2027 about $185; derived comparator 177.7 |
| D&A | 40.0 | None | 24.0 | None |
| Tax | 0.0 | None | 0.0 | NOL/full valuation allowance |

### O2 Corridor Hybrid — P1

| Line | Outcome | Guidance | Latest-quarter annualized run rate | P1 target or signed contract |
|---|---:|---|---:|---|
| Revenue | 167.6 | FY2026 about $9; residual Q4 $3 | 12.0 | Derived target 167.5; no binding contract |
| Gross margin | 0.0% | None | −166.7% | Gross breakeven during H1 2027 near 500 trucks |
| Capex | 178.0 | None | 144.0 | FY2027 about $185; derived comparator 177.7 |
| D&A | 40.0 | None | 24.0 | None |
| Tax | 0.0 | None | 0.0 | NOL/full valuation allowance |

### O3 Solvent Retreat — P1

| Line | Outcome | Guidance | Latest-quarter annualized run rate | P1 target or signed contract |
|---|---:|---|---:|---|
| Revenue | 80.0 | FY2026 about $9; residual Q4 $3 | 12.0 | Derived target 167.5; no binding contract |
| Gross margin | −20.0% | None | −166.7% | Management breakeven target not achieved |
| Capex | 100.0 | None | 144.0 | Comparator 177.7; retreat stops expansion |
| D&A | 25.0 | None | 24.0 | None |
| Tax | 0.0 | None | 0.0 | Loss/NOL |

### O4 Funding Failure — P1

| Line | Outcome | Guidance | Latest-quarter annualized run rate | P1 target or signed contract |
|---|---:|---|---:|---|
| Revenue | 60.0 | FY2026 about $9; residual Q4 $3 | 12.0 | Target 167.5; failure interrupts ramp |
| Gross margin | −50.0% | None | −166.7% | Breakeven target not achieved |
| Capex | 80.0 | None | 144.0 | Comparator 177.7; spending stops at event |
| D&A | 25.0 | None | 24.0 | None |
| Tax | 0.0 | None | 0.0 | Loss/NOL |

O1/O2 revenue is about 1,297% above the Q3 run rate, margin improves by 166.7 points, capex is 23.6% above the run rate, and D&A is 66.7% above it. These deviations reflect explicit 2027 volume, gross-breakeven, and capex targets; revenue and capex are within 0.1% of the time-weighted targets. O3 revenue/capex are 52.2%/43.7% below those targets because retreat begins. O4 is 64.2%/55.0% below because operations stop during P1. No outcome is more than 2% above the applicable time-weighted guidance/target.

## O1 — OEM Platform (44%)

The representative path converts DaaS interest into series production but misses management’s $5 billion/30,000-truck 2030 aspiration: P4 revenue is $2,537.5 on 11,000 average DaaS trucks. DaaS becomes the majority of paid miles in P2, reaches 18,000 average trucks in P5, and 45,200 in P10. Price and mature miles remain at management’s $0.85 and 250,000 assumptions. Gross margin peaks below management’s 60% target and fades from 57% to 50% as outcome-dependent advantages erode. P10 owner-cash margin is **21.0%**. [M4–M7]

### Revenue drivers

| Period/end date | TaaS trucks | TaaS revenue | DaaS trucks | DaaS revenue | DaaS paid-mile share | Total revenue | Growth | Gross margin |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
| P1 / 2027-10-29 | 300 | 120.0 | 224 | 47.6 | 48.3% | 167.6 | n.m. | 0.0% |
| P2 / 2028-10-29 | 500 | 200.0 | 1,800 | 382.5 | 81.8% | 582.5 | 247.6% | 25.0% |
| P3 / 2029-10-29 | 500 | 200.0 | 5,500 | 1,168.8 | 93.2% | 1,368.8 | 135.0% | 42.0% |
| P4 / 2030-10-29 | 500 | 200.0 | 11,000 | 2,337.5 | 96.5% | 2,537.5 | 85.4% | 50.0% |
| P5 / 2031-10-29 | 450 | 180.0 | 18,000 | 3,825.0 | 98.0% | 4,005.0 | 57.8% | 55.0% |
| P6 / 2032-10-29 | 350 | 140.0 | 26,000 | 5,525.0 | 98.9% | 5,665.0 | 41.4% | 57.0% |
| P7 / 2033-10-29 | 250 | 100.0 | 34,000 | 7,225.0 | 99.4% | 7,325.0 | 29.3% | 56.0% |
| P8 / 2034-10-29 | 150 | 60.0 | 40,000 | 8,500.0 | 99.7% | 8,560.0 | 16.9% | 54.0% |
| P9 / 2035-10-29 | 100 | 40.0 | 44,000 | 9,350.0 | 99.8% | 9,390.0 | 9.7% | 52.0% |
| P10 / 2036-10-29 | 50 | 20.0 | 45,200 | 9,605.0 | 99.9% | 9,625.0 | 2.5% | 50.0% |

### Income statement and discounted owner cash

| Period | Revenue | Cost | Gross profit | R&D | SG&A | Pretax | Tax | Net income | SBC memo | Owner cash | PV owner cash |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| P1 | 167.6 | 167.6 | 0.0 | 850.0 | 200.0 | (1,050.0) | 0.0 | (1,050.0) | 220 | (1,192.8) | (1,092.5) |
| P2 | 582.5 | 436.9 | 145.6 | 880.0 | 225.0 | (959.4) | 0.0 | (959.4) | 230 | (1,136.8) | (953.7) |
| P3 | 1,368.8 | 793.9 | 574.9 | 920.0 | 250.0 | (595.1) | 0.0 | (595.1) | 240 | (863.7) | (663.7) |
| P4 | 2,537.5 | 1,268.8 | 1,268.8 | 950.0 | 300.0 | 18.8 | 0.8 | 18.0 | 250 | (342.1) | (240.8) |
| P5 | 4,005.0 | 1,802.3 | 2,202.8 | 980.0 | 350.0 | 872.8 | 36.7 | 836.1 | 260 | 462.1 | 297.8 |
| P6 | 5,665.0 | 2,436.0 | 3,229.1 | 1,000.0 | 400.0 | 1,829.1 | 76.8 | 1,752.2 | 260 | 1,442.4 | 851.6 |
| P7 | 7,325.0 | 3,223.0 | 4,102.0 | 1,100.0 | 475.0 | 2,527.0 | 106.1 | 2,420.9 | 250 | 2,171.1 | 1,174.0 |
| P8 | 8,560.0 | 3,937.6 | 4,622.4 | 1,225.0 | 550.0 | 2,847.4 | 368.1 | 2,479.3 | 240 | 2,292.2 | 1,135.3 |
| P9 | 9,390.0 | 4,507.2 | 4,882.8 | 1,325.0 | 625.0 | 2,932.8 | 615.9 | 2,316.9 | 230 | 2,172.0 | 985.3 |
| P10 | 9,625.0 | 4,812.5 | 4,812.5 | 1,400.0 | 700.0 | 2,712.5 | 569.6 | 2,142.9 | 220 | 2,020.8 | 839.6 |

P10 owner cash is **$2,020.825 derived**: `$2,142.875 net income + $130 D&A - $245 capex - $7.05 WC investment`.

### Owner-cash bridge, funding, and operating balance sheet

| Period | Net income | D&A | Capex | WC investment | Owner cash | Owner funding | Operating cash | PP&E | NWC | Intangible | Invested capital |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| P1 | (1,050.0) | 40 | 178 | 4.8 | (1,192.8) | 1,192.8 | 500 | 332 | (54.2) | 617 | 1,394.8 |
| P2 | (959.4) | 60 | 225 | 12.4 | (1,136.8) | 1,136.8 | 500 | 497 | (41.7) | 617 | 1,572.3 |
| P3 | (595.1) | 80 | 325 | 23.6 | (863.7) | 863.7 | 500 | 742 | (18.1) | 617 | 1,840.9 |
| P4 | 18.0 | 100 | 425 | 35.1 | (342.1) | 342.1 | 500 | 1,067 | 16.9 | 617 | 2,200.9 |
| P5 | 836.1 | 120 | 450 | 44.0 | 462.1 | 0 | 500 | 1,397 | 60.9 | 617 | 2,574.9 |
| P6 | 1,752.2 | 140 | 400 | 49.8 | 1,442.4 | 0 | 500 | 1,657 | 110.7 | 617 | 2,884.7 |
| P7 | 2,420.9 | 150 | 350 | 49.8 | 2,171.1 | 0 | 500 | 1,857 | 160.5 | 617 | 3,134.5 |
| P8 | 2,479.3 | 150 | 300 | 37.1 | 2,292.2 | 0 | 500 | 2,007 | 197.6 | 617 | 3,321.6 |
| P9 | 2,316.9 | 140 | 260 | 24.9 | 2,172.0 | 0 | 500 | 2,127 | 222.5 | 617 | 3,466.5 |
| P10 | 2,142.9 | 130 | 245 | 7.1 | 2,020.8 | 0 | 500 | 2,242 | 229.5 | 617 | 3,588.5 |

Operating cash is held at $500: negative owner cash is the contribution needed to maintain it, while positive owner cash is available to owners. No debt, acquisition, dividend, or buyback flow is separately forecast.

### Partition-rule tests

Formal common impairment triggers O4 first; durable exit triggers O3 second; O1 requires DaaS paid-mile share above 50%, Tier-1 series production, and OEM factory installation by P5 and persisting through P6; repeated paid service without those tests is O2 at P10.

| Period | Formal impairment | Durable retreat | Paid service | DaaS share | Tier-1 series | OEM install | O1 pass |
|---|---:|---:|---:|---:|---:|---:|---:|
| P1 | 0 | 0 | 1 | 48.3% | 0 | 0 | 0 |
| P2 | 0 | 0 | 1 | 81.8% | 1 | 1 | 0 |
| P3 | 0 | 0 | 1 | 93.2% | 1 | 1 | 0 |
| P4 | 0 | 0 | 1 | 96.5% | 1 | 1 | 0 |
| P5 | 0 | 0 | 1 | 98.0% | 1 | 1 | 1 |
| P6 | 0 | 0 | 1 | 98.9% | 1 | 1 | 1 |
| P7 | 0 | 0 | 1 | 99.4% | 1 | 1 | 1 |
| P8 | 0 | 0 | 1 | 99.7% | 1 | 1 | 1 |
| P9 | 0 | 0 | 1 | 99.8% | 1 | 1 | 1 |
| P10 | 0 | 0 | 1 | 99.9% | 1 | 1 | 1 |

P5’s flag incorporates forecast persistence at P6. The path satisfies no other complete ordered test.

### Terminal value and valuation

O1 growth fades to 2.50% in P10, approximately two points above terminal `g=0.50%`; gross margin fades from 57% in P6 to 50%, and capex from $450 in P5 to $245 in P10. Terminal reinvestment sets RONIC equal to `r` because Research found no structural moat.

| Terminal line | Value |
|---|---:|
| Revenue | 9,673.125 |
| Gross margin | 50.0% |
| Pretax income | 2,726.063 |
| Tax | 572.473 |
| NOPAT/net income | 2,153.589 |
| D&A | 130.650 |
| Capex | 245.921 |
| WC investment | 1.444 |
| Net reinvestment | 116.714 |
| Owner cash | 2,036.875 |
| Terminal growth `g` | 0.50% |
| Reinvestment rate, `116.714 / 2,142.875` | 5.4466% |
| Implied RONIC, `g / reinvestment rate` | 9.18% |
| Balance-sheet RONIC | 9.18% |
| Terminal value at P10 | 23,466.302 |

Outcome-dependent IP, AUMOVIO, OEM integration, and data advantages support the explicit ramp only; no time-boxed or structural moat survives into terminal value.

| Valuation component | Value |
|---|---:|
| PV of P1–P10 owner cash | 2,333.106 |
| PV of terminal value | 9,750.205 |
| Adjusted excess assets | 455.196 |
| Equity value | 12,538.507 |
| Diluted shares | 2,211.447857 |
| **Per-share value** | **$5.6698** |

Holding P6 pre-fade gross margin, R&D/revenue, SG&A/revenue, D&A/revenue, and capex/revenue through P10 and terminal produces **$5.4525/share**. It is slightly lower because P6 capex/revenue is materially above the faded P10 ratio.

## O2 — Corridor Hybrid (23%)

Aurora retains a paid, safety-credible corridor service, but neither a Tier-1 series-production program nor an OEM factory-installed program becomes observable. TaaS stays larger and DaaS never exceeds half of paid miles. Revenue reaches $285 million in P10, but fixed engineering costs leave only $1.2 million pretax profit and a **0.35% owner-cash margin**. The outcome needs **$3.151 billion** of nominal owner funding.

### Revenue drivers

| Period | TaaS trucks | TaaS revenue | DaaS trucks | DaaS revenue | Total revenue | DaaS share | Gross margin |
|---|---:|---:|---:|---:|---:|---:|---:|
| P1 | 300 | 120.0 | 224 | 47.6 | 167.6 | 48.3% | 0% |
| P2 | 450 | 180.0 | 250 | 53.1 | 233.1 | 41.0% | 10% |
| P3 | 500 | 200.0 | 300 | 63.8 | 263.8 | 42.9% | 20% |
| P4 | 500 | 200.0 | 320 | 68.0 | 268.0 | 44.4% | 28% |
| P5 | 500 | 200.0 | 350 | 74.4 | 274.4 | 46.7% | 32% |
| P6 | 500 | 200.0 | 360 | 76.5 | 276.5 | 47.4% | 35% |
| P7 | 500 | 200.0 | 370 | 78.6 | 278.6 | 48.1% | 35% |
| P8 | 500 | 200.0 | 380 | 80.8 | 280.8 | 48.7% | 34% |
| P9 | 500 | 200.0 | 390 | 82.9 | 282.9 | 49.4% | 33% |
| P10 | 500 | 200.0 | 400 | 85.0 | 285.0 | 50.0% | 32% |

Truck economics are judgments, not company forecasts. DaaS share assumes 0.85 DaaS paid miles per TaaS paid mile per truck.

### Income, owner cash, and discounting

Tax is zero through P9; P10 uses 4.2%, the federal 21% rate applied to the 20% of taxable income not sheltered under the NOL limitation. SBC remains an expense.

| Period | Revenue | Cost | Gross profit | R&D | SG&A | Pretax | Tax | Net income | SBC memo | Owner cash | PV owner cash |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| P1 | 167.6 | 167.6 | 0.0 | 850 | 200 | (1,050.0) | 0 | (1,050.0) | 220 | (1,191.2) | (1,091.1) |
| P2 | 233.1 | 209.8 | 23.3 | 650 | 155 | (781.7) | 0 | (781.7) | 180 | (858.0) | (719.8) |
| P3 | 263.8 | 211.0 | 52.8 | 420 | 105 | (472.3) | 0 | (472.3) | 140 | (502.9) | (386.4) |
| P4 | 268.0 | 193.0 | 75.0 | 300 | 75 | (300.0) | 0 | (300.0) | 100 | (305.0) | (214.7) |
| P5 | 274.4 | 186.6 | 87.8 | 210 | 55 | (177.2) | 0 | (177.2) | 80 | (172.3) | (111.1) |
| P6 | 276.5 | 179.7 | 96.8 | 140 | 40 | (83.2) | 0 | (83.2) | 70 | (78.3) | (46.2) |
| P7 | 278.6 | 181.1 | 97.5 | 100 | 32 | (34.5) | 0 | (34.5) | 60 | (31.5) | (17.0) |
| P8 | 280.8 | 185.3 | 95.5 | 80 | 28 | (12.5) | 0 | (12.5) | 55 | (9.6) | (4.7) |
| P9 | 282.9 | 189.5 | 93.3 | 70 | 26 | (2.7) | 0 | (2.7) | 50 | (1.7) | (0.8) |
| P10 | 285.0 | 193.8 | 91.2 | 65 | 25 | 1.2 | 0.1 | 1.1 | 45 | 1.0 | 0.4 |

### Owner-cash bridge, funding, and operating balance sheet

| Period | Net income | D&A | Capex | WC investment | Owner cash | Funding | Cash | PP&E | NWC | Intangible | Invested capital |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| P1 | (1,050.0) | 40 | 178 | 3.2 | (1,191.2) | 1,191.2 | 500 | 332.0 | (55.8) | 617 | 1,393.2 |
| P2 | (781.7) | 55 | 130 | 1.3 | (858.0) | 858.0 | 500 | 407.0 | (54.5) | 617 | 1,469.5 |
| P3 | (472.3) | 60 | 90 | 0.6 | (502.9) | 502.9 | 500 | 437.0 | (53.9) | 617 | 1,500.1 |
| P4 | (300.0) | 60 | 65 | 0.1 | (305.0) | 305.0 | 500 | 442.0 | (53.8) | 617 | 1,505.2 |
| P5 | (177.2) | 55 | 50 | 0.1 | (172.3) | 172.3 | 500 | 437.0 | (53.7) | 617 | 1,500.3 |
| P6 | (83.2) | 45 | 40 | 0.0 | (78.3) | 78.3 | 500 | 432.0 | (53.6) | 617 | 1,495.4 |
| P7 | (34.5) | 35 | 32 | 0.0 | (31.5) | 31.5 | 500 | 429.0 | (53.6) | 617 | 1,492.4 |
| P8 | (12.5) | 30 | 27 | 0.0 | (9.6) | 9.6 | 500 | 426.0 | (53.5) | 617 | 1,489.5 |
| P9 | (2.7) | 25 | 24 | 0.0 | (1.7) | 1.7 | 500 | 425.0 | (53.5) | 617 | 1,488.5 |
| P10 | 1.1 | 22 | 22.1 | 0.0 | 1.0 | 0 | 500 | 425.1 | (53.4) | 617 | 1,488.7 |

P1 owner cash is `$−1,050 + $40 − $178 − $3.212 = $−1,191.212 million`. Aurora’s filing says additional capital will be needed before self-sustaining positive free cash flow; policy nevertheless imposes fixed-share owner funding. [M1, Note 1]

### Partition-rule tests

| Period | Formal impairment | Durable retreat | Paid service | DaaS share | Tier-1 series | OEM install | O1 pass | O2 pass |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
| P1 | 0 | 0 | 1 | 48.3% | 0 | 0 | 0 | 0 |
| P2 | 0 | 0 | 1 | 41.0% | 0 | 0 | 0 | 0 |
| P3 | 0 | 0 | 1 | 42.9% | 0 | 0 | 0 | 0 |
| P4 | 0 | 0 | 1 | 44.4% | 0 | 0 | 0 | 0 |
| P5 | 0 | 0 | 1 | 46.7% | 0 | 0 | 0 | 0 |
| P6 | 0 | 0 | 1 | 47.4% | 0 | 0 | 0 | 0 |
| P7 | 0 | 0 | 1 | 48.1% | 0 | 0 | 0 | 0 |
| P8 | 0 | 0 | 1 | 48.7% | 0 | 0 | 0 | 0 |
| P9 | 0 | 0 | 1 | 49.4% | 0 | 0 | 0 | 0 |
| P10 | 0 | 0 | 1 | 50.0% | 0 | 0 | 0 | 1 |

O2 is the residual at P10 after O4, O3, and O1 fail. No period satisfies another outcome’s complete test.

### Terminal value and valuation

O2 revenue growth is 0.75% in P10, within two points of `g=0.25%`; terminal RONIC equals `r`.

| Terminal line | Value |
|---|---:|
| Revenue | 285.713 |
| Gross margin | 32.0% |
| Pretax income | 1.203 |
| Tax | 0.051 |
| NOPAT/net income | 1.152 |
| D&A | 22.055 |
| Capex | 22.072 |
| WC investment | 0.014 |
| Net reinvestment | 0.031 |
| Owner cash | 1.121 |
| Terminal growth `g` | 0.25% |
| Reinvestment rate | 2.7233% |
| Implied RONIC | 9.18% |
| Balance-sheet RONIC | 9.18% |
| Terminal value at P10 | 12.555 |

| Valuation component | Value |
|---|---:|
| PV of P1–P10 owner cash | (2,591.333) |
| PV of terminal value | 5.217 |
| Adjusted excess assets | 455.196 |
| Unfloored equity value | (2,130.921) |
| Unfloored per-share value | ($0.9636) |
| **Floored per-share value** | **$0.0000** |

Holding loss-making P6 ratios through terminal produces an unfloored **($1.0246)/share** and floored **$0**. A perpetuity from negative economics is not meaningful, so the sensitivity assigns no positive terminal value.

## O3 — Solvent Retreat (23%)

Paid service continues briefly, but by P2 the board chooses a durable exit without a formal insolvency or common-equity impairment process. Operations wind down through P3. P1 owner-cash margin is **−1,201.3%**.

### Revenue drivers

| Period | TaaS trucks | TaaS revenue | DaaS trucks | DaaS revenue | Revenue | DaaS share | Gross margin |
|---|---:|---:|---:|---:|---:|---:|---:|
| P1 | 150 | 60.0 | 94 | 20.0 | 80.0 | 44.0% | (20%) |
| P2 | 40 | 16.0 | 19 | 4.0 | 20.0 | 37.0% | (50%) |
| P3 | 0 | 0 | 0 | 0 | 0 | 0% | n.m. |
| P4 | 0 | 0 | 0 | 0 | 0 | 0% | n.m. |
| P5 | 0 | 0 | 0 | 0 | 0 | 0% | n.m. |
| P6 | 0 | 0 | 0 | 0 | 0 | 0% | n.m. |
| P7 | 0 | 0 | 0 | 0 | 0 | 0% | n.m. |
| P8 | 0 | 0 | 0 | 0 | 0 | 0% | n.m. |
| P9 | 0 | 0 | 0 | 0 | 0 | 0% | n.m. |
| P10 | 0 | 0 | 0 | 0 | 0 | 0% | n.m. |

Pretax equals net income and tax is zero. SBC of $180, $100, and $20 in P1–P3 remains inside expenses.

### Income, owner cash, and recovery

| Period | Revenue | Cost | R&D | SG&A | Restructuring | Net income | D&A | Capex | Owner cash | Recovery | Total flow | PV flow |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| P1 | 80 | 96 | 700 | 170 | 0 | (886) | 25 | 100 | (961) | 0 | (961) | (880.2) |
| P2 | 20 | 30 | 250 | 100 | 150 | (510) | 20 | 20 | (510) | 0 | (510) | (427.8) |
| P3 | 0 | 0 | 30 | 40 | 100 | (170) | 10 | 0 | (160) | 657.3 | 497.3 | 382.1 |
| P4 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| P5 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| P6 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| P7 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| P8 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| P9 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| P10 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |

The **$657.3 recovery is a judgment**: $500 cash at 100%, $259 PP&E at 25% ($64.75), and $617 intangibles at 15% ($92.55). No Aurora-specific bids or appraisals support these percentages. NWC liabilities and wind-down costs are treated through restructuring cash flows.

### Funding and operating balance sheet

| Period | Cash | PP&E before sale | NWC | Intangible | Invested capital | Owner funding | Post-sale assets |
|---|---:|---:|---:|---:|---:|---:|---:|
| P1 | 500 | 269 | (59) | 617 | 1,327 | 961 | 1,327 |
| P2 | 500 | 269 | (59) | 617 | 1,327 | 510 | 1,327 |
| P3 | 500 | 259 | (59) | 617 | 1,317 | 160 | 0 |
| P4 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| P5 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| P6 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| P7 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| P8 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| P9 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| P10 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |

The path requires **$1.631 billion** of nominal owner funding before recoveries. Without outside capital, the same path would likely migrate to O4.

### Partition-rule tests

| Period | Formal impairment | Retreat decision | Paid service | DaaS share | Tier-1 | OEM install | O3 pass |
|---|---:|---:|---:|---:|---:|---:|---:|
| P1 | 0 | 0 | 1 | 44.0% | 0 | 0 | 0 |
| P2 | 0 | 1 | 1 | 37.0% | 0 | 0 | 0 |
| P3 | 0 | 1 | 0 | 0% | 0 | 0 | 1 |
| P4 | 0 | 1 | 0 | 0% | 0 | 0 | 1 |
| P5 | 0 | 1 | 0 | 0% | 0 | 0 | 1 |
| P6 | 0 | 1 | 0 | 0% | 0 | 0 | 1 |
| P7 | 0 | 1 | 0 | 0% | 0 | 0 | 1 |
| P8 | 0 | 1 | 0 | 0% | 0 | 0 | 1 |
| P9 | 0 | 1 | 0 | 0% | 0 | 0 | 1 |
| P10 | 0 | 1 | 0 | 0% | 0 | 0 | 1 |

The P2 decision becomes the O3 test once paid service ceases and the retreat is durable in P3. O4 remains false; no complete O1/O2 test is met.

### Valuation

| Valuation component | Value |
|---|---:|
| PV of operating cash and recovery | (925.930) |
| Adjusted excess assets | 455.196 |
| Unfloored equity value | (470.734) |
| Unfloored per-share value | ($0.2129) |
| **Floored per-share value** | **$0.0000** |

There is no terminal value because the path exits in P3.

## O4 — Funding Failure (10%)

Liquidity runs out during P1 and Aurora enters a formal restructuring, insolvency, or liquidation process. P1 owner-cash margin is **−1,658.3%**. Common recovery is **zero as a judgment** because the filing says more capital is required, modeled pre-event burn exceeds operating liquidity, and common ranks behind process costs and creditors.

P1 pretax equals net income, tax is zero, and $180 SBC remains in R&D/SG&A.

### Pre-event schedule

| Period | Revenue | Cost | R&D | SG&A | Restructuring | Net income | D&A | Capex | Owner cash | Recovery | Total flow | PV flow |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| P1 | 60 | 90 | 650 | 160 | 100 | (940) | 25 | 80 | (995) | 0 | (995) | (911.339) |
| P2 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| P3 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| P4 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| P5 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| P6 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| P7 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| P8 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| P9 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| P10 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |

TaaS contributes $40 from 100 trucks and DaaS $20 from 94 trucks. DaaS paid-mile share is 54.1%, but Tier-1/OEM milestones are absent and the first-priority formal-impairment test prevents O1 overlap.

Immediately before the event, the operating balance sheet contains $500 cash, $249 PP&E, $(59) NWC, and $617 intangibles. All enter the proceeding. The $455.196 adjusted excess asset is added once at valuation, while the discounted pre-event outflow captures its consumption.

### Partition-rule tests

| Period | Formal impairment | Retreat | Paid service | DaaS share | Tier-1 | OEM install | O4 pass |
|---|---:|---:|---:|---:|---:|---:|---:|
| P1 | 1 | n/a | 0 | 54.1% | 0 | 0 | 1 |
| P2 | 1 | n/a | 0 | 0% | 0 | 0 | 1 |
| P3 | 1 | n/a | 0 | 0% | 0 | 0 | 1 |
| P4 | 1 | n/a | 0 | 0% | 0 | 0 | 1 |
| P5 | 1 | n/a | 0 | 0% | 0 | 0 | 1 |
| P6 | 1 | n/a | 0 | 0% | 0 | 0 | 1 |
| P7 | 1 | n/a | 0 | 0% | 0 | 0 | 1 |
| P8 | 1 | n/a | 0 | 0% | 0 | 0 | 1 |
| P9 | 1 | n/a | 0 | 0% | 0 | 0 | 1 |
| P10 | 1 | n/a | 0 | 0% | 0 | 0 | 1 |

O4 wins the ordered test in P1, so no later condition overlaps it.

### Valuation

| Valuation component | Value |
|---|---:|
| PV of pre-event common flow | (911.339) |
| Adjusted excess assets | 455.196 |
| Unfloored equity value | (456.143) |
| Unfloored per-share value | ($0.2063) |
| **Floored per-share value** | **$0.0000** |

There is no terminal value after formal impairment.

## Cross-outcome checks and sensitivities

### Rate sensitivity

Parentheses are unfloored values.

| Outcome | 8.18% | 9.18% | 10.18% |
|---|---:|---:|---:|
| O1 OEM Platform | $6.8769 | $5.6698 | $4.7305 |
| O2 Corridor Hybrid | $0.0000 (−$0.9864) | $0.0000 (−$0.9636) | $0.0000 (−$0.9415) |
| O3 Solvent Retreat | $0.0000 (−$0.2153) | $0.0000 (−$0.2129) | $0.0000 (−$0.2104) |
| O4 Funding Failure | $0.0000 (−$0.2101) | $0.0000 (−$0.2063) | $0.0000 (−$0.2025) |

Higher rates make the negative early flows slightly less negative in O2–O4; the equity floor binds at every tested rate.

### Period-1 deviations and post-balance-sheet cash

- O1/O2 revenue is about 1,297% above the annualized $12 Q3 run rate but matches the $167.5338 blended target within 0.1%. The run-rate deviation follows management’s 2027 ramp and gross-breakeven objective; absent binding price, mileage, and acceptance commitments, no faster ramp is used.
- O1/O2 capex matches the blended comparator within 0.2%. O3/O4 are 44%/55% lower because expansion stops.
- O1/O2 gross margin is 167 percentage points above Q3’s negative run rate but below the medium-term objective. O3/O4 retain negative economics.
- P1 owner-cash margins are O1 −711.7%, O2 −710.7%, O3 −1,201.3%, and O4 −1,658.3%.
- Estimated October 1–29 cash use of $78.804 is removed from excess assets. The remaining $171.196 proportional Q4 use is embedded in P1 owner cash.

### Important limitations

- Management disclosed targets, not binding price-per-mile, paid-mile, utilization, or minimum-volume commitments. Truck economics and ramps are judgments.
- The AUMOVIO and OEM evidence supports a plausible O1 mechanism, but no disclosed series-production award or factory-installed revenue commitment existed at valuation.
- Aurora reported a $2.688 billion federal NOL, but Section 382 limitations and state taxes are not quantified.
- O1 needs $3.535 billion, O2 $3.151 billion, and O3 $1.631 billion of nominal owner contributions with fixed shares. Actual equity financing would dilute value; unavailable financing would move the path to O4.
- O3 recovery marks and O4 zero recovery are judgments because no Aurora-specific sale or proceeding terms exist.
- Terminal RONIC is capped at `r`. No Research moat was structural beyond P10.

## Change log

| Finding | ID | Probability before → after | Value before → after |
|---|---|---:|---:|
| Ten-year platform DCF, including owner funding and terminal fade | O1 | 44% → 44% | Not modeled → $5.6698 |
| Corridor cash burn exhausts terminal value; equity floor binds | O2 | 23% → 23% | Not modeled → $0.0000 |
| Wind-down cash burn exceeds judgmental recovery; floor binds | O3 | 23% → 23% | Not modeled → $0.0000 |
| Formal funding failure leaves no supported common recovery | O4 | 10% → 10% | Not modeled → $0.0000 |

Probability-weighted scenario value is **$2.4947/share**, derived as `44%×$5.6698179505 + 23%×$0 + 23%×$0 + 10%×$0`. Probabilities sum to **1.000000000**. This is a scenario value, not a statistical expectation or market-price inference.

## Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | OEM Platform | 44% | $5.6698 |
| O2 | Corridor Hybrid | 23% | $0.0000 |
| O3 | Solvent Retreat | 23% | $0.0000 |
| O4 | Funding Failure | 10% | $0.0000 |