# Ladder Capital model evidence and results

Valuation date 2026-12-16. The US Treasury December 15 10-year par yield is 4.84% and the December 1 Damodaran trailing-adjusted-payout implied premium is 4.62%. The discount rate is 9.46%, diluted Class A is 125.992003 million, excess assets are zero, and corporate debt share of invested capital is 67.17751058%. USD millions except dollars per share. Sources and evidence below were retrieved December 16, 2026. [US Treasury Daily Par Yield Curve, December 15 row](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value_month=0&type=daily_treasury_yield_curve), [NYU Stern Damodaran Online Equity Risk Premiums](https://pages.stern.nyu.edu/adamodar/New_Home_Page/home.htm), [Ladder September 2026 Form 10-Q cover, balance sheet and Note 6](https://www.sec.gov/Archives/edgar/data/1577670/000157767026000055/ladr-20260930.htm).

| ID | Driver | Tested range low to high | Weighted value at ends | Evidence and decision |
|---|---|---|---|---|
| N1 | Effective loan yield, A–C | All-year shift −45/+40 bp | $0.0105 / $1.6763 | Keep. TRTX Q3 supplemental pp. 6 and 8 reported 7.27% portfolio yield and new production at SOFR +302 bp. KREF Q3 portfolio loan highlights reported 7.0%. Goldman Sachs Real Estate Finance Trust September 10-Q Note 3 reported 6.42% contractual rate, with fee comparability limited. Ladder 7.3% including nonaccruals and 7.6% on new Q3 production. |
| N2 | Unsecured funding cost, A–C | −35/+65 bp | $1.3769 / $0.0105 | Raise the 2027 effective blended rates 10 bp to 5.76%/5.72%/5.99%. Starwood September Note 11 executed at 6.11% and 6.28% effective. Simon September p. 47 sold ratable unsecured tranches at 5.25% and 5.65%. Leave longer term blend. |
| N3 | Consolidated cash payroll, SBC and G&A, A–C | 0.89–1.14 times forecast | $1.1068 / $0.0105 | Keep. Ladder June 2026 Note 12 and compensation MD&A identify immediate recognition of early-year grants and later scheduled vesting. The 2024 proxy Compensation Discussion and Analysis describes recurring incentive compensation and scaling with performance. |
| N4 | Economic loan credit loss, A–C | 0.60–1.70 times forecast | $1.0159 / $0.0105 | Keep. TRTX September Note 3 Plano and REO detail shows about 30% erosion on one position along with large repayments. Ares September Note 3 and MD&A p. 38–39 show about 12% on one multifamily loan and a recovery above reduced carrying value on another resolved position. |
| N5 | Securities yield, A–C | −50/+35 bp | $0.1336 / $0.8074 | Raise the 2027 effective rate from 5.35% to 5.50% on the new primary issue pricing and Ladder's most recent reported rate. BANK5 2026-5YR25 AAA A1–A3 cleared at 5.51–5.61%, BBCMS 2026-5C43 A2–A3 at 5.82–5.85% and longer duration. Keep 4.95% at P10. |

[TRTX Q3 2026 Supplemental Financial Information](https://www.sec.gov/Archives/edgar/data/1630472/000163047226000031/trtx3q26exhibit992.htm), [KKR Real Estate Finance Q3 2026 Results](https://www.sec.gov/Archives/edgar/data/1631596/000162828026067907/a202609-exhibit99x1.htm), [Goldman Sachs Real Estate Finance Trust Q3 2026 Form 10-Q](https://www.sec.gov/Archives/edgar/data/2027537/000162828026073702/gsreft-20260930.htm), [Starwood Property Trust Q3 2026 Form 10-Q](https://www.sec.gov/Archives/edgar/data/1465128/000146512826000031/stwd-20260930.htm), [Simon Property Group Q3 2026 Form 10-Q](https://www.sec.gov/Archives/edgar/data/1063761/000110465926123591/spg-20260930x10q.pdf#page=47), [Ladder June 2026 Form 10-Q](https://www.sec.gov/Archives/edgar/data/1577670/000157767026000040/ladr-20260630.htm), [Ladder 2024 Proxy](https://www.sec.gov/Archives/edgar/data/1577670/000157767024000011/ladr-20240422.htm), [TRTX Q3 2026 Form 10-Q](https://www.sec.gov/Archives/edgar/data/1630472/000163047226000030/trtx-20260930.htm), [Ares CRE Q3 2026 Form 10-Q](https://acre.ares.com/media/document/94de6e6e-8f40-4f7b-9269-8a294428473c/assets/acre10Q2026Q3.pdf?disposition=inline#page=39), [BANK5 2026-5YR25 Rule 433 pricing](https://www.sec.gov/Archives/edgar/data/2159643/000153949726003063/n6218_x13-a1pricing.htm), [BBCMS 2026-5C43 Rule 433 pricing](https://www.sec.gov/Archives/edgar/data/1541480/000153949726002671/n6166_x7-publicpricing.htm).

| ID | Last period and operating margin | Persistence basis | Moat beyond it | R | Benchmark |
|---|---|---|---|---:|---|
| A | 10, 9.25% | Mix returns toward mortgages, lower credit and ordinary rent, without durable pricing premium. | None | 9.46% | None |
| B | 10, 15.37% | Larger contemporaneously priced loan book spreads platform and property costs across more income. | None | 9.46% | None |
| C | 10, 7.00% | Reduced corporate debt and smaller loan and operating platform after runoff. | None | 9.46% | None |

| ID | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Pre-fade ratios |
|---|---:|---:|---:|---:|
| A | $0.2176 | $0.0886 | $0.0000 | $0.0000 |
| B | $1.9056 | $0.8450 | $0.0000 | $0.7501 |
| C | $0.0000 | $0.0000 | $0.0000 | $0.0000 |
| D | $0.2121 | $0.2082 | $0.2101 | $0.2101 |
| Weighted | $0.5114 | $0.2281 | $0.0105 | $0.1605 |

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| A | Selective Rotation | 0.55 | $0.1632 |
| B | Channel Share Gain | 0.20 | $1.3098 |
| C | Defensive Runoff | 0.20 | $0.0000 |
| D | Creditor Restructuring | 0.05 | $0.2101 |
| Weighted | | 1.00 | $0.3622 |

D includes the single declared fourth-quarter payment at P1 end. Shares purchased on the valuation date are entitled to that distribution if held through the record date. The assumed P3 liquidation returns zero to common. [Ladder, December 15, 2026 Q4 distribution announcement, opening paragraph](https://finance.yahoo.com/real-estate/articles/ladder-capital-corp-announces-fourth-131600147.html).
