# KLAR — Review

No model, outcome-table, change-log, source, or JSON error required correction. The four outcomes changed by Refute reproduce from their drivers; Compare changed only the topic record. The final probability-weighted value remains **$10.71 per share**.

Figures are USD millions except per-share amounts. The valuation date is **November 12, 2026**. Probabilities are judgments; calculated amounts are derived. Sources were reopened through **November 12, 2026, 19:34 CT**.

## Recalculation checks

- Equity hurdle: **9.51%**
- Diluted shares: **449.226682 million**
- Excess assets: **$0**
- Corrected financing share:

\[
L=\frac{735}{735+2{,}441+225}=21.6112907968\%
\]

- Probability total: **1.000000000**
- Exact weighted value: **$10.708382890**
- Weighted value rounded to cents: **$10.71**
- All owner-cash bridges, discount factors, terminal values, balance-sheet roll-forwards, equity floors, change-log effects, and JSON fields passed.

The calculations are reproducible in [06-review-final.ps1](C:/Users/Dylan/projects/company-reports/KLAR/KLAR-20261113T000653Z-96f4/workings/06-review-final.ps1).

### TTM baseline recheck

| Line | FY2025 | H1 2026 | H1 2025 | TTM: FY2025 + H1 2026 − H1 2025 |
|---|---:|---:|---:|---:|
| Revenue | 3,509 | 2,054 | 1,524 | **4,039** |
| Net income attributable to common | (294) | (1) | (153) | **(142)** |
| D&A and impairments | 125 | 44 | 77 | **92** |
| Capex | 30 | 16 | 14 | **32** |
| Working-capital investment | 172 | (12) | (165) | **325** |
| SBC | 157 | 67 | 85 | **139** |

Source: [SEC/Klarna, H1 2026 interim report, financial statements and cash-flow statement, pp. 3–7](https://www.sec.gov/Archives/edgar/data/2003292/000162828026057573/h126exno994klarnagrouppl.htm).

## Applied-finding verification

- **R1:** The H1 filing reports $2.441 billion of equity excluding NCI, $225 million of NCI and $2.666 billion of total equity; subsidiary AT1 instruments are classified as NCI. General debt of $735 million reproduces from $399 million senior notes, $179 million subordinated notes, $92 million commercial paper and $65 million leases. The corrected \(L\) and all stated effects reproduce. [SEC/Klarna, H1 2026 interim report, statement of financial position p. 4, statements of changes in equity pp. 5–6, Notes 8–9 pp. 15–16](https://www.sec.gov/Archives/edgar/data/2003292/000162828026057573/h126exno994klarnagrouppl.htm).

- **R2:** Rebuilding the first terminal year from terminal operating ratios, interest on period-10 closing debt, and \(L\) times terminal net investment reproduces the corrected terminal receipts and valuations. The weighted effect is **−$0.015970368** after R1.

- **R3:** Terminal RONC based on NOPAT and total operating reinvestment reproduces at **12.3409%, 8.1964%, 7.8516% and 1.7898%** for O1–O4. It remains a diagnostic with no valuation effect.

- **R4:** The release says deposits were 88% of funding, but does not assign 88% of every credit or partner asset to deposits. Treating that allocation as a judgment remains supported and has no valuation effect. [Klarna, Q2 2026 earnings release, “Our Capital light approach,” p. 8](https://www.sec.gov/Archives/edgar/data/2003292/000162828026057573/q22026earningsrelease.htm).

- **C1:** The Fiserv/Clover, Consumer FX, Wayfair and Mollie announcements support adding distribution evidence, while Wayfair and Mollie show multi-provider availability and do not establish exclusive placement or Klarna unit economics. The disclosure-only application remains supported; the rejected one-point O3-to-O1 test reproduces at **+$0.18468713675** per share. Sources: [Fiserv/Clover announcement, paragraphs 1–3](https://investors.klarna.com/News--Events/news/news-details/2026/Klarna-Expands-Fiserv-Partnership-to-Enterprise-Merchants-After-Going-Live-at-100000-U-S--Locations-via-Clover/default.aspx), [Consumer FX announcement, paragraphs 1–4](https://investors.klarna.com/News--Events/news/news-details/2026/Klarna-Launches-Consumer-FX-Shop-From-Klarna-Merchants-Worldwide-Regardless-of-Currency/default.aspx), [Wayfair renewal, paragraphs 1–4](https://investors.klarna.com/News--Events/news/news-details/2026/Wayfair-and-Klarna-Deepen-Ties-With-More-Flexible-Payment-Options-Across-U-S--and-Canada/default.aspx), [Mollie expansion, paragraphs 1–6](https://investors.klarna.com/News--Events/news/news-details/2026/Klarna-Expands-Partnership-With-Mollie-Bringing-Enhanced-Dispute-Management-and-Consumer-FX-to-Merchants-Across-Europe/default.aspx), [Wayfair, “Pay Over Time”](https://www.wayfair.com/pay-over-time), and [Mollie, “Klarna,” Overview and Pricing](https://www.mollie.com/payments/klarna).

R1 and R2’s change logs contain O1–O4; C1 records its unchanged O1, O3 and weighted values. No Review-stage change log is needed because this stage changes no outcome, probability, or value.

## Reprinted changed schedules

Only O1–O4 are reprinted because Refute changed their calculations. O5 was unchanged.

### O1 — Capital-light network

| Period end | Revenue | Common NI | D&A | Capex | WC investment | Other reinvestment | Net borrowing | Owner cash | PV |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 2027-11-12 | 4,866.809847 | 191.463924 | 102.203007 | 38.934479 | 48.668098 | 219.006443 | 44.174778 | 31.232688 | 28.520398 |
| 2028-11-12 | 5,642.475478 | 340.737426 | 112.849510 | 50.782279 | 45.139804 | 242.626446 | 48.776471 | 163.814878 | 136.598455 |
| 2029-11-12 | 6,364.076567 | 507.319646 | 120.917455 | 63.640766 | 44.548536 | 254.563063 | 52.263646 | 317.748382 | 241.947986 |
| 2030-11-12 | 7,024.961441 | 666.150865 | 126.449306 | 77.274576 | 42.149769 | 266.948535 | 56.172839 | 462.400131 | 321.516179 |
| 2031-11-12 | 7,586.958356 | 807.270257 | 128.978292 | 91.043500 | 37.934792 | 273.130501 | 59.027027 | 593.166783 | 376.623945 |
| 2032-11-12 | 8,089.759569 | 923.980810 | 129.436153 | 105.166874 | 40.448798 | 275.051825 | 62.938853 | 695.688318 | 403.359265 |
| 2033-11-12 | 8,545.162118 | 1,028.654702 | 128.177432 | 119.632270 | 42.725811 | 273.445188 | 66.481914 | 787.510780 | 416.946233 |
| 2034-11-12 | 8,909.455871 | 1,106.671005 | 133.641838 | 133.641838 | 44.547279 | 267.283676 | 67.390695 | 862.230744 | 416.862926 |
| 2035-11-12 | 9,233.092643 | 1,167.285711 | 138.496390 | 138.496390 | 46.165463 | 258.526594 | 65.847887 | 928.441541 | 409.893048 |
| 2036-11-12 | 9,510.085422 | 1,200.846418 | 142.651281 | 142.651281 | 47.550427 | 266.282392 | 67.823323 | 954.836923 | 384.938558 |

Terminal revenue **9,795.387985**; NOPAT **1,329.723919**; net investment **323.247803**; net borrowing **69.858023**; owner cash **982.024166**.

Explicit PV **3,137.206993**; terminal PV **6,081.397580**; equity value **9,218.604573**; per share **$20.521053050**.

### O2 — Deposit-bank expansion

| Period end | Revenue | Common NI | D&A | Capex | WC investment | Other reinvestment | Net borrowing | Owner cash | PV |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 2027-11-12 | 4,876.322802 | 140.707741 | 102.402779 | 39.010582 | 48.763228 | 219.434526 | 44.261125 | (19.836692) | (18.114046) |
| 2028-11-12 | 5,632.617704 | 254.341267 | 112.652354 | 50.693559 | 45.060942 | 259.100414 | 52.343100 | 64.481805 | 53.768712 |
| 2029-11-12 | 6,358.175238 | 379.402413 | 120.805330 | 63.581752 | 44.507227 | 292.476061 | 60.459685 | 160.102387 | 121.909197 |
| 2030-11-12 | 6,999.715120 | 504.817931 | 125.994872 | 76.996866 | 41.998291 | 314.987180 | 66.560067 | 263.390532 | 183.140773 |
| 2031-11-12 | 7,559.692330 | 629.227848 | 128.514770 | 90.716308 | 37.798462 | 325.066770 | 70.251125 | 374.412203 | 237.728418 |
| 2032-11-12 | 8,062.174850 | 739.649165 | 128.994798 | 104.808273 | 40.310874 | 330.549169 | 74.920622 | 467.896269 | 271.285704 |
| 2033-11-12 | 8,517.607641 | 833.438366 | 127.764115 | 119.246507 | 42.588038 | 340.704306 | 80.993658 | 539.657288 | 285.720626 |
| 2034-11-12 | 8,913.775438 | 905.980023 | 133.706632 | 133.706632 | 44.568877 | 338.723467 | 82.834423 | 605.522102 | 292.751931 |
| 2035-11-12 | 9,270.326455 | 969.240849 | 139.054897 | 139.054897 | 46.351632 | 343.002079 | 84.144363 | 664.031501 | 293.159972 |
| 2036-11-12 | 9,548.436249 | 996.078526 | 143.226544 | 143.226544 | 47.742181 | 353.292141 | 86.668694 | 681.712897 | 274.829736 |

Terminal revenue **9,834.889337**; NOPAT **1,128.553551**; net investment **413.065352**; net borrowing **89.268754**; owner cash **699.924735**.

Explicit PV **1,996.181023**; terminal PV **4,334.435689**; equity value **6,330.616712**; per share **$14.092254457**.

### O3 — Checkout commoditization

| Period end | Revenue | Common NI | D&A | Capex | WC investment | Other reinvestment | Net borrowing | Owner cash | PV |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 2027-11-12 | 4,268.264980 | (35.077803) | 93.901830 | 42.682650 | 21.341325 | 128.047949 | 21.215825 | (112.032073) | (102.303053) |
| 2028-11-12 | 4,476.760843 | 7.375291 | 98.488739 | 53.721130 | 22.383804 | 125.349304 | 22.252173 | (73.338035) | (61.153555) |
| 2029-11-12 | 4,647.980241 | 57.468515 | 97.607585 | 65.071723 | 23.239901 | 116.199506 | 23.103236 | (26.331794) | (20.050219) |
| 2030-11-12 | 4,779.176060 | 90.007625 | 100.362697 | 76.466817 | 23.895880 | 105.141873 | 22.722516 | 7.588268 | 5.276276 |
| 2031-11-12 | 4,908.688083 | 121.330087 | 98.173762 | 88.356385 | 24.543440 | 93.265074 | 23.338279 | 36.677228 | 23.287754 |
| 2032-11-12 | 5,017.056812 | 147.958397 | 100.341136 | 100.341136 | 25.085284 | 80.272909 | 22.769265 | 65.369470 | 37.901141 |
| 2033-11-12 | 5,147.539181 | 168.905360 | 102.950784 | 102.950784 | 25.737696 | 72.065549 | 21.136544 | 92.238660 | 48.835600 |
| 2034-11-12 | 5,271.080122 | 185.867672 | 105.421602 | 105.421602 | 26.355401 | 63.252961 | 19.365524 | 115.624834 | 55.901169 |
| 2035-11-12 | 5,387.002704 | 202.634217 | 107.740054 | 107.740054 | 26.935014 | 59.257030 | 18.627213 | 135.069387 | 59.631113 |
| 2036-11-12 | 5,521.677772 | 207.925413 | 110.433555 | 110.433555 | 27.608389 | 60.738455 | 19.092893 | 138.671462 | 55.904827 |

Terminal revenue **5,659.719716**; NOPAT **284.400916**; net investment **90.555515**; net borrowing **19.570216**; owner cash **142.363589**.

Explicit PV **103.231055**; terminal PV **818.734553**; equity value **921.965608**; per share **$2.052339375**.

### O4 — Credit retrenchment

| Period end | Revenue | Common NI | D&A | Capex | WC investment | Other reinvestment | Net borrowing | Owner cash | PV |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 2027-11-12 | 3,655.065020 | (446.805332) | 84.066495 | 25.585455 | (36.550650) | (182.753251) | (60.032911) | (229.053302) | (209.161996) |
| 2028-11-12 | 3,285.490416 | (528.052667) | 78.851770 | 26.283923 | (26.283923) | (131.419617) | (45.442361) | (363.223641) | (302.877178) |
| 2029-11-12 | 3,061.192513 | (461.494799) | 73.468620 | 30.611925 | (15.305963) | (91.835775) | (32.416598) | (343.912964) | (261.870881) |
| 2030-11-12 | 2,941.145747 | (342.574345) | 67.646352 | 38.234895 | (5.882291) | (29.411457) | (13.983630) | (291.852769) | (202.931143) |
| 2031-11-12 | 2,905.851998 | (253.513563) | 66.834596 | 46.493632 | 0.000000 | 0.000000 | (4.395945) | (237.568544) | (150.841221) |
| 2032-11-12 | 2,911.146061 | (164.681401) | 64.045213 | 55.311775 | 2.911146 | 14.555730 | 1.887409 | (171.527431) | (99.451402) |
| 2033-11-12 | 2,954.813252 | (97.150942) | 65.005892 | 65.005892 | 5.909627 | 29.548133 | 7.662879 | (124.945822) | (66.152351) |
| 2034-11-12 | 3,013.909517 | (30.955645) | 66.306009 | 66.306009 | 6.027819 | 45.208643 | 11.072861 | (71.119246) | (34.384041) |
| 2035-11-12 | 3,068.159888 | 31.953075 | 67.499518 | 67.499518 | 6.136320 | 61.363198 | 14.587517 | (20.958925) | (9.253052) |
| 2036-11-12 | 3,114.182286 | 32.101823 | 68.512010 | 68.512010 | 6.228365 | 62.283646 | 14.806330 | (21.603858) | (8.709506) |

Terminal revenue **3,160.895021**; NOPAT **82.973494**; net investment **69.539690**; net borrowing **15.028425**; owner cash **$(22.258464)**.

Explicit PV **$(1,345.632771)**; terminal PV **$(112.027564)**; unfloored equity **$(1,457.660335)**, or **$(3.244821365)** per share. The common-equity floor produces a reported value of **$0.00**.

## Final outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | Capital-light network | 0.23 | $20.52 |
| O2 | Deposit-bank expansion | 0.39 | $14.09 |
| O3 | Checkout commoditization | 0.24 | $2.05 |
| O4 | Credit retrenchment | 0.11 | $0.00 |
| O5 | Resolution event | 0.03 | $0.00 |

**Weighted fair value: $10.71 per share.**

The unrounded schedules give $10.708382890. Weighting the required cent-rounded table values gives $10.7067; both round to **$10.71**.

**Ledger:** `ID | Type | Finding and evidence | Disposition | Applied | Signed per-share effect`

_No Review-stage ledger rows. No error or unsupported applied change was found._

```json
[
  {"name": "Capital-light network", "probability": 0.23, "fair_value": 20.52},
  {"name": "Deposit-bank expansion", "probability": 0.39, "fair_value": 14.09},
  {"name": "Checkout commoditization", "probability": 0.24, "fair_value": 2.05},
  {"name": "Credit retrenchment", "probability": 0.11, "fair_value": 0.00},
  {"name": "Resolution event", "probability": 0.03, "fair_value": 0.00}
]
```