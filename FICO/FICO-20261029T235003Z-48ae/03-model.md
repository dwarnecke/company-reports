# FICO — Stage: Model

**Valuation date:** 2026-10-29. **Currency:** USD millions except per-share data. **Hurdle:** `r = 9.18%`. **Diluted shares:** 21.630635 million, fixed. **Evidence labels:** **F** = sourced fact; **D** = derived; **J** = judgment. Retrieval time for linked sources: **2026-10-29 19:44 CDT**.

The probability-weighted scenario value is **$486.53 per share (D)**. Representative-path values are O1 **$832.01**, O2 **$624.84**, O3 **$303.53**, O4 **$168.97**, and O5 **$2.00**. No model-stage evidence reproduced a calculation error or contradicted a retained outcome, so the Weigh-stage IDs and probabilities are unchanged.

The complete deliverable and reproducible Decimal calculations are saved in [model.md](C:/Users/Dylan/AppData/Local/Temp/claude/C--Users-Dylan-projects-agent-targets/88a136bc-2e9e-444b-bb74-7be4b69f0a1c/scratchpad/head/runs/FICO-20261029T235003Z-48ae/drafts/model.md) and [model_calc.ps1](C:/Users/Dylan/AppData/Local/Temp/claude/C--Users-Dylan-projects-agent-targets/88a136bc-2e9e-444b-bb74-7be4b69f0a1c/scratchpad/head/runs/FICO-20261029T235003Z-48ae/model_calc.ps1).

## Evidence and timing

The latest filing reports Q3 revenue of $674.188, net income of $237.172, nine-month D&A of $12.123, nine-month capex of $27.846, cash of $248.444, carrying debt of $5,582.389, and a $4,097.135 stockholders’ deficit. Q3 Scores/Software revenue was $458.897/$215.291, with segment margins of 90.85%/25.57%. These are **F** from Fair Isaac’s [June 2026 Form 10-Q](https://www.sec.gov/Archives/edgar/data/814547/000081454726000030/fico-20260630.htm), condensed statements pp. 1–4, Notes 5–7 pp. 9–10 and Note 11 pp. 15–17. Updated FY2026 guidance was revenue $2.530bn and GAAP net income $850m (**F**), from the [Q3 earnings release](https://www.sec.gov/Archives/edgar/data/814547/000081454726000031/exhibit991erq32026.htm), “Outlook.”

Two contradictions remain inside the outcome distribution:

- Management said it was not seeing FICO mortgage volume loss, but Fannie Mae reported VantageScore 4.0 in 37% of September 2026 conventional DU applications. See FICO’s [Q3 call transcript](https://investors.fico.com/static-files/26eb6ed3-179e-471c-aa2c-5419fcc3aaa0), pp. 7–8, and Fannie Mae’s [Credit Score Models initiative](https://singlefamily.fanniemae.com/originating-underwriting/credit-score-models), “VantageScore 4.0 Lender Expansion.”
- Software revenue grew 2% while ARR grew 10%, platform ARR grew 62%, and non-platform ARR fell 17%. The model therefore does not translate ARR growth one-for-one into revenue.

FICO’s October 23 preferred program holds the wholesale mortgage price at $10 for a Classic FICO plus FICO 10T bundle, but only for participating lenders that commit to FICO (**F**, not a volume guarantee). See FICO, [“FICO Holds Mortgage Score Pricing at $10”](https://investors.fico.com/news-releases/news-release-details/fico-holds-mortgage-score-pricing-10-lenders-enrolled-preferred), paragraphs 1–3.

P1 covers 2026-10-30 through 2027-10-29 and is constructed as `63/92 of FY2027 Q1 + FY2027 Q2–Q4 + 29/92 of FY2028 Q1`. The FY2026 starting segment run rate is **Scores $1,675.300 + Software $854.700 = $2,530.000 (D/J)**.

Cash generated between June 30 and the valuation date is not a future DCF receipt. Operating invested capital is rolled to the valuation date, but the audited research-stage excess-cash amount of **$98.444** is retained rather than adding an unsupported October cash estimate. The $1.5bn ASR had already been paid by June 30. The workforce plan’s $27m charge occurred in fiscal Q4 2026 while substantially all cash expenditure remained future, so $27m is deducted in P1 without expensing it again in forecast NI. See FICO’s [October 6 Form 8-K](https://www.sec.gov/Archives/edgar/data/814547/000119312526415732/d127042d8k.htm), Item 2.05.

## Period-1 comparison

“Margin” is owner-cash margin. The Q3 run rate normalizes working capital to the TTM ratio:

`(237.172 + 4.218 − 10.098 − 674.188×19.854/2,393.575)×4 = $902.799`, or 33.48% (**D**).

| Outcome | P1 line | Outcome | Guidance | Q3 annualized run rate | Management term |
|---|---:|---:|---:|---:|---|
| O1 | Revenue | 2,741.1 | 2,530.0 | 2,696.752 | $10 mortgage bundle |
| O1 | Owner-cash margin | 30.0% | Not guided | 33.48% | 15% position reduction; $27m cash charge |
| O1 | Capex / D&A / tax | 43.9 / 17.8 / 24.5% | Not guided / about 24% tax | 40.392 / 16.872 / 24.63% | None |
| O2 | Revenue | 2,639.1 | 2,530.0 | 2,696.752 | $10 mortgage bundle |
| O2 | Owner-cash margin | 29.9% | Not guided | 33.48% | 15% position reduction; $27m cash charge |
| O2 | Capex / D&A / tax | 42.2 / 17.2 / 24.5% | Not guided / about 24% tax | 40.392 / 16.872 / 24.63% | None |
| O3 | Revenue | 2,515.3 | 2,530.0 | 2,696.752 | $10 mortgage bundle |
| O3 | Owner-cash margin | 26.1% | Not guided | 33.48% | 15% position reduction; $27m cash charge |
| O3 | Capex / D&A / tax | 40.2 / 16.3 / 24.5% | Not guided / about 24% tax | 40.392 / 16.872 / 24.63% | None |
| O4 | Revenue | 2,362.1 | 2,530.0 | 2,696.752 | $10 mortgage bundle |
| O4 | Owner-cash margin | 26.1% | Not guided | 33.48% | 15% position reduction; $27m cash charge |
| O4 | Capex / D&A / tax | 37.8 / 15.4 / 24.5% | Not guided / about 24% tax | 40.392 / 16.872 / 24.63% | None |
| O5 | Revenue | 2,362.1 | 2,530.0 | 2,696.752 | Capital event overrides operating target |
| O5 | Owner-cash margin | 2.0% | Not guided | 33.48% | Distress receipt assumption |
| O5 | Capex / D&A / tax | 37.8 / 15.4 / 24.5% | Not guided / about 24% tax | 40.392 / 16.872 / 24.63% | None |

O1/O2 revenue is 8.3%/4.3% above FY2026 guidance because P1 is a later twelve-month period. O4/O5 revenue is 12.4% below the Q3 run rate because displacement begins immediately. Every P1 owner-cash margin is more than 10% below the normalized Q3 margin: O1/O2 include the $27m cash charge and a full year of $316.510 interest versus Q3 annualized net interest of $239.508; O3/O4 add franchise deterioration; O5 is a distress assumption.

## Assumption register

| Assumption | Value | Outcomes | Evidence/type and uncertainty |
|---|---|---|---|
| Starting revenue | Scores 1,675.300; Software 854.700 | O1–O4 | D/J from 9M26 filing and FY26 guidance residual; Q4 mix not guided |
| Scores growth, P1→P10 | O1 `7.5,7,6.5,6,5.5,5,4.5,4,3,3`; O2 `6,5.5,5,4.5,4,3.5,3.5,3,3,3`; O3 `−7,−7,−6,−5,−4,−3,−2,−1,1,1`; O4 `−9,−8,−7,−6,−4,−2,−1,0,2,2` | O1–O4 | J, sized to mortgage share/take tests; mortgage revenue and units are not disclosed |
| Software growth, P1→P10 | O1 `10,10,9,8,7,6,5,4,3,3`; O2 `1,1,1,1.5,1.5,2,2,2,2,2`; O3 `12,12,11,10,9,8,7,6,4,4`; O4 `−2,−2,−1,0,1,1,1.5,2,2,2` | O1–O4 | J; ARR conversion and migration timing uncertain |
| Scores margins P1/P5/P10 | O1 90.0/88.5/86.0%; O2 89.5/87.5/85.0%; O3 88.0/78.0/70.0%; O4 86.0/66.0/55.0% | O1–O4 | J anchored to 9M26 margin of 90.21% |
| Software margins P1/P5/P10 | O1 29/33/36%; O2 28/29/29%; O3 29/33/35%; O4 26/21/25% | O1–O4 | J anchored to 9M26 margin of 27.56% |
| Corporate expense | O1 6.5→4.0%; O2 6.5→4.5%; O3 7.0→5.0%; O4 6.5→4.5% of revenue | O1–O4 | J; 9M26 unallocated expense $152.411 and workforce action |
| SBC | O1 7.5→5.0%; O2/O3 7.5→5.5%; O4 7.0→4.5% | O1–O4 | J; 9M26 SBC $141.910; remains expensed and is not added back |
| Interest | $316.510 annually | O1–O4 | D from $5.610bn face debt and rates; refinancing spread uncertain |
| Financing | Debt held at $5.610bn; zero net borrowing; shares fixed | All | Policy assumption; model gives no benefit for management’s stated debt-paydown plan |
| Tax | 24.5% P1; 25% thereafter | O1–O4 | J anchored to Q3 24.6% and management’s approximately 24% FY rate |
| P1 D&A/capex/WC | 0.65%/1.60%/0.90% of revenue; O4 WC 0.40% | O1–O4 | J anchored to TTM 0.674%/1.699%/0.829% |
| Other reinvestment | P1 $27m; P6–P10 fades to amount required by terminal RONIC | O1–O4 | D/J; captures otherwise-expensed intangible reinvestment |
| Opening operating IC | $1,281.000 | O1–O4 | D/J: June minimum cash 150 + NWC 225.655 + PP&E 90.988 + net lease asset 7.466 + goodwill 791.815 + 15.076 pre-valuation reinvestment |
| Inflation deflator | 2% annually | All | J anchored to the Federal Reserve’s [2% objective](https://www.federalreserve.gov/monetarypolicy/2026-07-mpr-summary.htm), “Inflation” |
| Terminal growth | O1 3.5%; O2/O3 3.0%; O4 1.5% | O1–O4 | J, below CBO’s approximate long-run nominal GDP implication; [2026–2036 outlook](https://www.cbo.gov/publication/62105), Figure 2-1 |
| Terminal RONIC | O1 20%; O2 15%; O3 9.18%; O4 7% | O1–O4 | J; only O1/O2 use Research’s structural brand/trust moat for above-r returns |
| O5 event | Capital event at P2; P1 OCF margin 2%; recovery $0 | O5 | J; June deficit and senior claims are F |

## Common calculation conventions

For O1–O4:

- `Operating income = Scores revenue×margin + Software revenue×margin − corporate expense − SBC`.
- `NI common = (operating income − 316.510 interest)×(1−tax rate)`.
- `Owner cash = NI common + D&A − capex − WC investment − other reinvestment`.
- `IC(t) = IC(t−1) + capex − D&A + WC investment + other reinvestment`.
- `TV10 = OCF10×(1+g)/(r−g)`.

Debt face/minimum cash/owner funding are **$5,610/$150/$0** in every O1–O4 period. All four operating paths generate positive owner cash.

This is an equity DCF: NI and owner cash are already after interest. Debt is counted through interest and is not subtracted again. Excess cash is added once.

## O1 — Dual-engine renewal, 29%

The retained-score test passes throughout, while platform renewal passes from P4 onward. **Value: $832.01 per share.**

| P / end date | Scores rev | Software rev | Scores/Software mgn | Corp. | SBC | Op. income | Interest | Tax | NI |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| P1 / 2027-10-29 | 1,800.9 | 940.2 | 90.0% / 29.0% | 178.2 | 205.6 | 1,509.7 | 316.5 | 292.3 | 900.9 |
| P2 / 2028-10-29 | 1,927.0 | 1,034.2 | 90.0% / 30.0% | 183.6 | 213.2 | 1,647.8 | 316.5 | 332.8 | 998.4 |
| P3 / 2029-10-29 | 2,052.3 | 1,127.3 | 89.5% / 31.0% | 187.6 | 219.4 | 1,779.3 | 316.5 | 365.7 | 1,097.1 |
| P4 / 2030-10-29 | 2,175.4 | 1,217.4 | 89.0% / 32.0% | 190.0 | 223.9 | 1,911.8 | 316.5 | 398.8 | 1,196.4 |
| P5 / 2031-10-29 | 2,295.1 | 1,302.7 | 88.5% / 33.0% | 190.7 | 226.7 | 2,043.7 | 316.5 | 431.8 | 1,295.4 |
| P6 / 2032-10-29 | 2,409.8 | 1,380.8 | 88.0% / 34.0% | 189.5 | 227.4 | 2,173.1 | 316.5 | 464.2 | 1,392.5 |
| P7 / 2033-10-29 | 2,518.2 | 1,449.9 | 87.5% / 35.0% | 186.5 | 230.2 | 2,294.3 | 316.5 | 494.4 | 1,483.3 |
| P8 / 2034-10-29 | 2,619.0 | 1,507.9 | 87.0% / 35.5% | 185.7 | 227.0 | 2,401.1 | 316.5 | 521.2 | 1,563.5 |
| P9 / 2035-10-29 | 2,697.5 | 1,553.1 | 86.0% / 36.0% | 170.0 | 212.5 | 2,496.4 | 316.5 | 545.0 | 1,635.0 |
| P10 / 2036-10-29 | 2,778.5 | 1,599.7 | 86.0% / 36.0% | 175.1 | 218.9 | 2,571.3 | 316.5 | 563.7 | 1,691.1 |

| P | D&A | Capex | WC | Other | Owner cash | OCF mgn | Operating IC | DF | PV OCF |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| P1 | 17.8 | 43.9 | 24.7 | 27.0 | 823.2 | 30.0% | 1,358.7 | 1.0918 | 754.0 |
| P2 | 19.5 | 47.4 | 25.2 | 0.0 | 945.4 | 31.9% | 1,411.7 | 1.1920 | 793.1 |
| P3 | 21.3 | 50.2 | 25.4 | 0.0 | 1,042.7 | 32.8% | 1,466.1 | 1.3015 | 801.2 |
| P4 | 23.1 | 53.3 | 25.4 | 0.0 | 1,140.8 | 33.6% | 1,521.7 | 1.4209 | 802.9 |
| P5 | 24.8 | 56.1 | 25.2 | 0.0 | 1,238.9 | 34.4% | 1,578.2 | 1.5514 | 798.6 |
| P6 | 26.5 | 58.8 | 25.8 | 37.1 | 1,297.3 | 34.2% | 1,673.3 | 1.6938 | 765.9 |
| P7 | 27.8 | 61.1 | 26.2 | 80.0 | 1,343.8 | 33.9% | 1,812.9 | 1.8493 | 726.6 |
| P8 | 28.9 | 63.1 | 26.4 | 127.8 | 1,375.0 | 33.3% | 2,001.3 | 2.0190 | 681.0 |
| P9 | 29.8 | 63.8 | 25.5 | 181.3 | 1,394.2 | 32.8% | 2,242.1 | 2.2044 | 632.4 |
| P10 | 30.6 | 65.7 | 26.3 | 234.7 | 1,395.2 | 31.9% | 2,538.1 | 2.4067 | 579.7 |

| P | FICO order share | Real take | Retained | Platform ARR share | Real Software rev | SW mgn | Renewal | Capital break |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
| P1 | 80% | $9.50 | 1 | 58% | 921.7 | 29.0% | 0 | 0 |
| P2 | 78% | $9.25 | 1 | 65% | 994.0 | 30.0% | 0 | 0 |
| P3 | 76% | $9.00 | 1 | 72% | 1,062.2 | 31.0% | 0 | 0 |
| P4 | 74% | $8.75 | 1 | 78% | 1,124.7 | 32.0% | 1 | 0 |
| P5 | 72% | $8.50 | 1 | 82% | 1,179.9 | 33.0% | 1 | 0 |
| P6 | 70% | $8.25 | 1 | 85% | 1,226.1 | 34.0% | 1 | 0 |
| P7 | 68% | $8.00 | 1 | 87% | 1,262.2 | 35.0% | 1 | 0 |
| P8 | 66% | $7.75 | 1 | 89% | 1,286.9 | 35.5% | 1 | 0 |
| P9 | 64% | $7.50 | 1 | 91% | 1,299.6 | 36.0% | 1 | 0 |
| P10 | 62% | $7.25 | 1 | 92% | 1,312.3 | 36.0% | 1 | 0 |

## O2 — Score-funded plateau, 24%

The score franchise remains retained, but platform share stalls at 74%, real Software revenue remains near $822m, and Software margin stalls at 29%. **Value: $624.84 per share.**

| P / end date | Scores rev | Software rev | Scores/Software mgn | Corp. | SBC | Op. income | Interest | Tax | NI |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| P1 / 2027-10-29 | 1,775.8 | 863.2 | 89.5% / 28.0% | 171.5 | 197.9 | 1,461.6 | 316.5 | 280.5 | 864.5 |
| P2 / 2028-10-29 | 1,873.5 | 871.9 | 89.0% / 28.5% | 173.0 | 200.4 | 1,542.5 | 316.5 | 306.5 | 919.5 |
| P3 / 2029-10-29 | 1,967.2 | 880.6 | 88.5% / 29.0% | 173.7 | 202.2 | 1,620.4 | 316.5 | 326.0 | 977.9 |
| P4 / 2030-10-29 | 2,055.7 | 893.8 | 88.0% / 29.0% | 174.0 | 203.5 | 1,690.7 | 316.5 | 343.5 | 1,030.6 |
| P5 / 2031-10-29 | 2,137.9 | 907.2 | 87.5% / 29.0% | 173.6 | 204.0 | 1,756.2 | 316.5 | 359.9 | 1,079.7 |
| P6 / 2032-10-29 | 2,212.7 | 925.4 | 87.0% / 29.0% | 172.6 | 204.0 | 1,816.9 | 316.5 | 375.1 | 1,125.3 |
| P7 / 2033-10-29 | 2,290.2 | 943.9 | 86.5% / 29.0% | 171.4 | 203.7 | 1,879.6 | 316.5 | 390.8 | 1,172.3 |
| P8 / 2034-10-29 | 2,358.9 | 962.7 | 86.0% / 29.0% | 166.1 | 199.3 | 1,942.5 | 316.5 | 406.5 | 1,219.5 |
| P9 / 2035-10-29 | 2,429.7 | 982.0 | 85.0% / 29.0% | 153.5 | 187.6 | 2,008.8 | 316.5 | 423.1 | 1,269.2 |
| P10 / 2036-10-29 | 2,502.5 | 1,001.6 | 85.0% / 29.0% | 157.7 | 192.7 | 2,067.2 | 316.5 | 437.7 | 1,313.0 |

| P | D&A | Capex | WC | Other | Owner cash | OCF mgn | Operating IC | DF | PV OCF |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| P1 | 17.2 | 42.2 | 23.8 | 27.0 | 788.7 | 29.9% | 1,356.8 | 1.0918 | 722.4 |
| P2 | 18.1 | 43.9 | 23.3 | 0.0 | 870.4 | 31.7% | 1,406.0 | 1.1920 | 730.2 |
| P3 | 19.1 | 45.0 | 22.8 | 0.0 | 929.2 | 32.6% | 1,454.7 | 1.3015 | 714.0 |
| P4 | 20.1 | 46.3 | 22.1 | 0.0 | 982.2 | 33.3% | 1,503.0 | 1.4209 | 691.3 |
| P5 | 21.0 | 47.5 | 21.3 | 0.0 | 1,031.9 | 33.9% | 1,550.8 | 1.5514 | 665.2 |
| P6 | 22.0 | 48.6 | 21.3 | 35.4 | 1,041.8 | 33.2% | 1,634.3 | 1.6938 | 615.1 |
| P7 | 22.6 | 49.8 | 21.3 | 74.4 | 1,049.4 | 32.4% | 1,757.2 | 1.8493 | 567.5 |
| P8 | 23.3 | 50.8 | 21.3 | 117.0 | 1,053.6 | 31.7% | 1,923.0 | 2.0190 | 521.8 |
| P9 | 23.9 | 51.2 | 20.5 | 164.9 | 1,056.6 | 31.0% | 2,135.7 | 2.2044 | 479.3 |
| P10 | 24.5 | 52.6 | 21.0 | 213.5 | 1,050.4 | 30.0% | 2,398.3 | 2.4067 | 436.5 |

| P | Order share | Real take | Retained | Platform share | Real SW rev | SW mgn | Renewal | Capital |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
| P1 | 78% | $9.00 | 1 | 58% | 846.3 | 28.0% | 0 | 0 |
| P2 | 75% | $8.50 | 1 | 62% | 838.0 | 28.5% | 0 | 0 |
| P3 | 72% | $8.00 | 1 | 66% | 829.8 | 29.0% | 0 | 0 |
| P4 | 69% | $7.50 | 1 | 69% | 825.7 | 29.0% | 0 | 0 |
| P5 | 66% | $7.00 | 1 | 71% | 821.7 | 29.0% | 0 | 0 |
| P6 | 63% | $6.50 | 1 | 72% | 821.7 | 29.0% | 0 | 0 |
| P7 | 60% | $6.20 | 1 | 73% | 821.7 | 29.0% | 0 | 0 |
| P8 | 58% | $6.00 | 1 | 74% | 821.7 | 29.0% | 0 | 0 |
| P9 | 56% | $5.80 | 1 | 74% | 821.7 | 29.0% | 0 | 0 |
| P10 | 54% | $5.50 | 1 | 74% | 821.7 | 29.0% | 0 | 0 |

## O3 — Software-led pivot, 18%

Mortgage retention fails throughout P6–P10; platform renewal passes from P3 onward. Terminal RONIC is constrained to `r` because Research established no structural platform moat. **Value: $303.53 per share.**

| P / end date | Scores rev | Software rev | Scores/Software mgn | Corp. | SBC | Op. income | Interest | Tax | NI |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| P1 / 2027-10-29 | 1,558.0 | 957.3 | 88.0% / 29.0% | 176.1 | 188.6 | 1,284.0 | 316.5 | 237.0 | 730.4 |
| P2 / 2028-10-29 | 1,449.0 | 1,072.1 | 86.0% / 30.0% | 171.4 | 184.0 | 1,212.3 | 316.5 | 223.9 | 671.8 |
| P3 / 2029-10-29 | 1,362.0 | 1,190.1 | 83.0% / 31.0% | 168.4 | 181.2 | 1,149.8 | 316.5 | 208.3 | 624.9 |
| P4 / 2030-10-29 | 1,293.9 | 1,309.1 | 80.0% / 32.0% | 166.6 | 179.6 | 1,107.8 | 316.5 | 197.8 | 593.5 |
| P5 / 2031-10-29 | 1,242.2 | 1,426.9 | 78.0% / 33.0% | 165.5 | 178.8 | 1,095.5 | 316.5 | 194.7 | 584.2 |
| P6 / 2032-10-29 | 1,204.9 | 1,541.0 | 76.0% / 34.0% | 164.8 | 178.5 | 1,096.4 | 316.5 | 195.0 | 584.9 |
| P7 / 2033-10-29 | 1,180.8 | 1,648.9 | 74.0% / 35.0% | 164.1 | 178.3 | 1,108.5 | 316.5 | 198.0 | 594.0 |
| P8 / 2034-10-29 | 1,169.0 | 1,747.9 | 72.0% / 35.0% | 160.4 | 175.0 | 1,118.0 | 316.5 | 200.4 | 601.1 |
| P9 / 2035-10-29 | 1,180.7 | 1,817.8 | 70.0% / 35.0% | 149.9 | 164.9 | 1,147.9 | 316.5 | 207.8 | 623.5 |
| P10 / 2036-10-29 | 1,192.5 | 1,890.5 | 70.0% / 35.0% | 154.1 | 169.6 | 1,172.7 | 316.5 | 214.0 | 642.1 |

| P | D&A | Capex | WC | Other | Owner cash | OCF mgn | Operating IC | DF | PV OCF |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| P1 | 16.3 | 40.2 | 22.6 | 27.0 | 656.9 | 26.1% | 1,354.5 | 1.0918 | 601.7 |
| P2 | 17.6 | 45.4 | 22.7 | 0.0 | 621.4 | 24.6% | 1,405.0 | 1.1920 | 521.3 |
| P3 | 20.4 | 48.5 | 21.7 | 0.0 | 575.2 | 22.5% | 1,454.7 | 1.3015 | 441.9 |
| P4 | 23.4 | 52.1 | 20.8 | 0.0 | 544.0 | 20.9% | 1,504.2 | 1.4209 | 382.9 |
| P5 | 26.7 | 53.4 | 21.4 | 0.0 | 536.2 | 20.1% | 1,552.2 | 1.5514 | 345.6 |
| P6 | 30.2 | 54.9 | 21.4 | 29.0 | 509.8 | 18.6% | 1,627.4 | 1.6938 | 301.0 |
| P7 | 31.1 | 55.2 | 21.5 | 59.4 | 489.0 | 17.3% | 1,732.3 | 1.8493 | 264.4 |
| P8 | 30.6 | 55.4 | 21.6 | 90.0 | 464.7 | 15.9% | 1,868.8 | 2.0190 | 230.2 |
| P9 | 30.0 | 54.0 | 21.0 | 127.0 | 451.5 | 15.1% | 2,040.8 | 2.2044 | 204.8 |
| P10 | 30.8 | 55.5 | 21.6 | 163.6 | 432.3 | 14.0% | 2,250.6 | 2.4067 | 179.6 |

| P | Order share | Real take | Retained | Platform share | Real SW rev | SW mgn | Renewal | Capital |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
| P1 | 65% | $8.00 | 1 | 60% | 938.5 | 29.0% | 0 | 0 |
| P2 | 58% | $7.00 | 1 | 68% | 1,030.5 | 30.0% | 0 | 0 |
| P3 | 50% | $6.00 | 1 | 75% | 1,121.4 | 31.0% | 1 | 0 |
| P4 | 44% | $5.00 | 0 | 80% | 1,209.4 | 32.0% | 1 | 0 |
| P5 | 38% | $4.50 | 0 | 84% | 1,292.4 | 33.0% | 1 | 0 |
| P6 | 33% | $4.00 | 0 | 87% | 1,368.4 | 34.0% | 1 | 0 |
| P7 | 29% | $3.50 | 0 | 89% | 1,435.5 | 35.0% | 1 | 0 |
| P8 | 26% | $3.25 | 0 | 91% | 1,491.8 | 35.0% | 1 | 0 |
| P9 | 23% | $3.00 | 0 | 92% | 1,521.0 | 35.0% | 1 | 0 |
| P10 | 20% | $2.75 | 0 | 93% | 1,550.9 | 35.0% | 1 | 0 |

## O4 — Franchise contraction, 24%

Both final-window tests fail. The path remains outside O5 only while refinancing or waivers avoid a principal haircut, missed payment, or control-equity cure. **Value: $168.97 per share.**

| P / end date | Scores rev | Software rev | Scores/Software mgn | Corp. | SBC | Op. income | Interest | Tax | NI |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| P1 / 2027-10-29 | 1,524.5 | 837.6 | 86.0% / 26.0% | 153.5 | 165.3 | 1,210.0 | 316.5 | 218.9 | 674.6 |
| P2 / 2028-10-29 | 1,402.6 | 820.9 | 82.0% / 24.0% | 137.9 | 151.2 | 1,058.1 | 316.5 | 185.4 | 556.2 |
| P3 / 2029-10-29 | 1,304.4 | 812.6 | 76.0% / 22.0% | 124.9 | 137.6 | 907.6 | 316.5 | 147.8 | 443.3 |
| P4 / 2030-10-29 | 1,226.1 | 812.6 | 70.0% / 21.0% | 114.2 | 126.4 | 788.4 | 316.5 | 118.0 | 353.9 |
| P5 / 2031-10-29 | 1,177.1 | 820.8 | 66.0% / 21.0% | 105.9 | 115.9 | 727.5 | 316.5 | 102.7 | 308.2 |
| P6 / 2032-10-29 | 1,153.5 | 829.0 | 62.0% / 22.0% | 99.1 | 109.0 | 689.4 | 316.5 | 93.2 | 279.7 |
| P7 / 2033-10-29 | 1,142.0 | 841.4 | 60.0% / 23.0% | 95.2 | 103.1 | 680.4 | 316.5 | 91.0 | 272.9 |
| P8 / 2034-10-29 | 1,142.0 | 858.2 | 58.0% / 24.0% | 94.0 | 100.0 | 674.3 | 316.5 | 89.5 | 268.4 |
| P9 / 2035-10-29 | 1,164.8 | 875.4 | 55.0% / 25.0% | 91.8 | 91.8 | 675.9 | 316.5 | 89.8 | 269.5 |
| P10 / 2036-10-29 | 1,188.1 | 892.9 | 55.0% / 25.0% | 93.6 | 93.6 | 689.4 | 316.5 | 93.2 | 279.7 |

| P | D&A | Capex | WC | Other | Owner cash | OCF mgn | Operating IC | DF | PV OCF |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| P1 | 15.4 | 37.8 | 9.4 | 27.0 | 615.7 | 26.1% | 1,339.9 | 1.0918 | 563.9 |
| P2 | 15.6 | 33.4 | 6.7 | 0.0 | 531.7 | 23.9% | 1,364.3 | 1.1920 | 446.1 |
| P3 | 15.9 | 29.6 | 4.2 | 0.0 | 425.3 | 20.1% | 1,382.3 | 1.3015 | 326.8 |
| P4 | 16.3 | 26.5 | 4.1 | 0.0 | 339.6 | 16.7% | 1,396.6 | 1.4209 | 239.0 |
| P5 | 16.0 | 24.0 | 6.0 | 0.0 | 294.2 | 14.7% | 1,410.6 | 1.5514 | 189.7 |
| P6 | 15.5 | 22.8 | 7.9 | 8.9 | 255.5 | 12.9% | 1,434.8 | 1.6938 | 150.8 |
| P7 | 15.1 | 21.8 | 8.9 | 17.1 | 240.1 | 12.1% | 1,467.6 | 1.8493 | 129.8 |
| P8 | 14.8 | 21.0 | 10.0 | 24.8 | 227.4 | 11.4% | 1,508.6 | 2.0190 | 112.6 |
| P9 | 14.3 | 20.4 | 10.2 | 33.1 | 220.1 | 10.8% | 1,558.0 | 2.2044 | 99.8 |
| P10 | 14.6 | 20.8 | 10.4 | 43.3 | 219.7 | 10.6% | 1,618.0 | 2.4067 | 91.3 |

| P | Order share | Real take | Retained | Platform share | Real SW rev | SW mgn | Renewal | Capital |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
| P1 | 60% | $7.00 | 1 | 55% | 821.2 | 26.0% | 0 | 0 |
| P2 | 50% | $5.50 | 1 | 59% | 789.0 | 24.0% | 0 | 0 |
| P3 | 42% | $4.50 | 0 | 62% | 765.8 | 22.0% | 0 | 0 |
| P4 | 35% | $3.50 | 0 | 65% | 750.8 | 21.0% | 0 | 0 |
| P5 | 29% | $2.80 | 0 | 67% | 743.4 | 21.0% | 0 | 0 |
| P6 | 24% | $2.30 | 0 | 69% | 736.1 | 22.0% | 0 | 0 |
| P7 | 20% | $2.00 | 0 | 70% | 732.5 | 23.0% | 0 | 0 |
| P8 | 17% | $1.80 | 0 | 71% | 732.5 | 24.0% | 0 | 0 |
| P9 | 15% | $1.60 | 0 | 72% | 732.5 | 25.0% | 0 | 0 |
| P10 | 13% | $1.50 | 0 | 72% | 732.5 | 25.0% | 0 | 0 |

## O5 — Capital restructuring, 5%

This outcome is valued on its mechanism. P1 produces owner cash equal to 2% of $2,362.129 revenue, followed by a capital event at P2 and cancellation of old common.

| P / end date | Predecessor revenue | Pre-event OCF | PV receipt | Capital event | Recovery |
|---|---:|---:|---:|---:|---:|
| P1 / 2027-10-29 | 2,362.1 | 47.243 | 43.270 | 0 | — |
| P2 / 2028-10-29 | 1,800.0 (J) | 0 | 0 | 1 | 0 |
| P3–P10 | 0; old equity extinguished | 0 | 0 | 1 | 0 |

The unfloored June book residual is `−4,097.135 / 21.630635 = −$189.41/share (D)`; the common-recovery floor binds at $0. The separately received P1 cash is worth **$2.00/share**, making the outcome value $2.00. Excess cash is inside the failed estate and is not added separately.

| P | Order share | Real take | Retained | Platform share | Real SW rev | SW mgn | Renewal | Capital |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
| P1 | 55% | $6.00 | 1 | 55% | 821.2 | 20% | 0 | 0 |
| P2 | 35% | $3.00 | 0 | 60% | 700.0 | 15% | 0 | 1 |
| P3–P10 | 0% | $0 | 0 | 0% | 0 | 0% | 0 | 1 |

## Terminal economics

P10 revenue growth is 3.0%, 2.7%, 2.8% and 2.0% for O1–O4, respectively, each within 0.5 percentage point of `g`. Research’s TTM physical reinvestment was `40.671−16.144+19.854 = 44.381`, or only 5.445% of NI; the additional terminal reinvestment prevents accounting-light economics from creating free growth.

| ID | P10 revenue | NI mgn | D&A | Capex | WC | Other | Total reinvest. | Reinvest./NI | g | RONIC | r | Support |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---|
| O1 | 4,378.2 | 38.6% | 30.6 | 65.7 | 26.3 | 234.7 | 296.1 | 17.50% | 3.50% | 20.00% | 9.18% | Structural brand, trust and reputation moat |
| O2 | 3,504.2 | 37.5% | 24.5 | 52.6 | 21.0 | 213.5 | 262.6 | 20.00% | 3.00% | 15.00% | 9.18% | Structural score-brand moat; no Software excess-return credit |
| O3 | 3,083.0 | 20.8% | 30.8 | 55.5 | 21.6 | 163.6 | 209.9 | 32.68% | 3.00% | 9.18% | 9.18% | No structural platform moat |
| O4 | 2,081.0 | 13.4% | 14.6 | 20.8 | 10.4 | 43.3 | 59.9 | 21.43% | 1.50% | 7.00% | 9.18% | Below-r return after franchise erosion |

The forward balance-sheet check uses `ΔNI11 = g×NI10` and `ΔIC11 = terminal reinvestment`, reproducing the stated RONIC. Time-boxed mortgage approval and pricing benefits do not support terminal excess returns.

## Valuation and sensitivities

| ID | PV P1–P10 | TV at P10 | PV terminal | Excess asset | Equity value | Per share | r−100 bp | r+100 bp | P5 ratios held |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| O1 | 7,335.458 | 25,422.665 | 10,563.070 | 98.444 | 17,996.973 | **832.01** | 1,010.41 | 706.96 | 958.09 |
| O2 | 6,143.167 | 17,507.110 | 7,274.172 | 98.444 | 13,515.784 | **624.84** | 742.00 | 540.13 | 717.03 |
| O3 | 3,473.420 | 7,204.886 | 2,993.617 | 98.444 | 6,565.481 | **303.53** | 352.88 | 267.57 | 341.21 |
| O4 | 2,349.859 | 2,904.161 | 1,206.673 | 98.444 | 3,654.976 | **168.97** | 187.38 | 154.60 | 167.47 |
| O5 | 43.270 receipt | 0 | 0 | 0 separately | 43.270 | **2.00** | 2.02 | 1.98 | n/a |

The P5-ratios sensitivity repeats P5 segment growth, margins, corporate/SBC, D&A, capex and WC ratios through P10, with no terminal-fade intangible reinvestment, while retaining the same `g` and `r`.

## Partition audit

The capital test is applied first and is absorbing. Without a capital event, the retained-score and platform-renewal tests determine the four binary combinations:

- O1: retained + renewal.
- O2: retained + stall.
- O3: displaced + renewal.
- O4: displaced + stall.
- O5: capital event.

No representative forecast satisfies another outcome’s final-window combination. O3 temporarily passes retained through P3 and O4 through P2, but neither passes three of P6–P10 including P10.

The weighted scenario value is:

`0.29×832.01 + 0.24×624.84 + 0.18×303.53 + 0.24×168.97 + 0.05×2.00 = $486.53/share`.

This is a probability-weighted scenario value, not a statistical expectation.

## Change log

| Finding | ID | Probability before → after | Value before → after |
|---|---|---:|---:|
| First model-stage DCF; no contradictory primary finding changed the Weigh judgment | O1 | 29% → 29% | n/a → $832.01 |
| First model-stage DCF; no probability change | O2 | 24% → 24% | n/a → $624.84 |
| Terminal RONIC constrained to `r` because no structural platform moat was established | O3 | 18% → 18% | n/a → $303.53 |
| Terminal RONIC set below `r` after both franchise tests fail | O4 | 24% → 24% | n/a → $168.97 |
| P1 receipt plus zero common recovery | O5 | 5% → 5% | n/a → $2.00 |

## Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | Dual-engine renewal | 29% | $832.01 |
| O2 | Score-funded plateau | 24% | $624.84 |
| O3 | Software-led pivot | 18% | $303.53 |
| O4 | Franchise contraction | 24% | $168.97 |
| O5 | Capital restructuring | 5% | $2.00 |