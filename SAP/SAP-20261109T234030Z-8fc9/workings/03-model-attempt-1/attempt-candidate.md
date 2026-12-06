**Constants —** `r = 0.0906 = 0.0486 + 0.0420`, comprising the U.S. Treasury nominal 10-year par yield of **4.86% on November 6, 2026** ([U.S. Treasury, Daily Treasury Par Yield Curve Rates, 11/06/2026 row, 10-year column](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value=2026&type=daily_treasury_yield_curve)) and Damodaran’s **4.20% implied U.S. ERP on October 1, 2026**, trailing 12-month adjusted payout ([Damodaran, Current Data, “Equity Risk Premiums”](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm)); valuation date **November 9, 2026**; diluted shares **1,157m ADS/ordinary shares**; excess assets **€13,337m**; `L = €8,550m / €44,248m = 19.322907%`; schedules are **€m**, margins are percentages, and per-share values are **€/ADS**. Rate sources were retrieved November 9, 2026 at 18:26 CST.

# SAP SE — Model stage

The probability-weighted scenario value is **€145.35 per ADS**. This is a probability-weighted representative-path value, not a statistical expectation and not a market-price comparison.

No new primary evidence contradicted the five outcomes or their probabilities. One modeling-policy difference is important: Weigh described O1 and O2 as internally funded with cycle-neutral borrowing. The Model rule requires borrowing equal to `L × net investment` unless outcome-specific lender evidence supports another share. No such evidence supports a different share for O1–O4, so those paths use `L`; zero-borrowing values are shown separately. O5 loses ordinary funding access at default.

Two forecast paths satisfy lower-priority tests:

- O4 also satisfies the raw cost test from P4. The ordered rule assigns it to O4 because interface-driven demand loss is tested first.
- O5 satisfies the interface test at P3, but the contemporaneous default/restructuring trigger assigns it to O5.

## Evidence and normalization

Primary sources used below were retrieved or rechecked November 9, 2026 between 17:58 and 18:26 CST:

- **S1:** SAP SE, [Q3 2026 Quarterly Statement](https://www.sap.com/docs/download/investors/2026/sap-2026-q3-statement.pdf), pp. 1–4 guidance, pp. 8–11 statements, p. 15 cash flow, p. 16 adjustments, pp. 17–18 segments, pp. 20–21 SBC, acquisitions and litigation.
- **S2:** SAP, [Q3 2026 Presentation](https://www.sap.com/docs/download/investors/2026/sap-2026-q3-presentation.pdf), pp. 9–10 efficiency targets, p. 12 revenue, pp. 16–17 outlook, p. 21 cloud margin, p. 22 costs and p. 25 cash flow.
- **S3:** SAP SE, [2025 Form 20-F](https://www.sec.gov/Archives/edgar/data/1000184/000110465926020058/sap-20251231x20f.htm), cover; F-5–F-9; Notes B3, B6, E2, E3 and G1.
- **S4:** SAP SE, [H1 2026 Interim Report furnished to the SEC](https://www.sec.gov/Archives/edgar/data/1000184/000110465926087251/tm2621275d1_ex99-2.htm), pp. 15, 23–29, 38–42 and 49–50.
- **S5:** SAP, [fixed-income schedule and credit profile](https://www.sap.com/investors/en/stock/fixed-income.html), “Outstanding Debt as of September 30, 2026,” maturity table; ratings and revolving facility.
- **S6:** SAP, [S/4HANA and Business Suite 7 maintenance timetable](https://support.sap.com/en/release-upgrade-maintenance/maintenance-information/maintenance-strategy/s4hana-business-suite7.html), 2027/2030 deadlines.
- **S7:** SAP, [Business AI pricing](https://www.sap.com/products/artificial-intelligence/pricing.html), Base AI and Premium AI-unit pricing.
- **S8:** AWS, [AWS and SAP expand collaboration](https://aws.amazon.com/blogs/awsforsap/aws-and-sap-expand-collaboration-for-sap-business-ai-platform/), five-year term and seven additional regions through 2028.
- **S9:** European Commission, [binding SAP maintenance commitments](https://competition-policy.ec.europa.eu/about/news/commission-accepts-binding-commitments-sap-address-competition-concerns-about-services-its-popular-2026-07-09_en), July 9, 2026, ten-year commitment terms.
- **S10:** ECB, [Price stability objective](https://www.ecb.europa.eu/mopo/strategy/pricestab/html/index.en.html), symmetric 2% medium-term inflation target.

The normalized TTM operating reference is:

`(€10,654m reported EBIT + €416m settled Teradata cost + €19m restructuring) / €39,387m revenue = 28.15%.`

This is derived. Forecast operating margins include recurring SBC and recurring acquisition-related expense. SBC is shown only as a disclosure and is never added back. Financial income from the separately valued assets, including the TTM equity-investment gains, is excluded.

## Period 1 construction

P1 is November 9, 2026–November 8, 2027. The common remaining-Q4 component is:

`(€40,700.8m implied FY2026 revenue − €29,703m Q1–Q3 revenue) × 53/92 days = €6,335.69m.`

The €40,700.8m figure is derived from management’s statement that 2026 total-revenue growth should approximate 2025’s 10.6%; it is not formal total-revenue guidance. Formal guidance was cloud revenue of €25.8–€26.2bn, cloud-and-software revenue of €36.3–€36.8bn, non-IFRS operating profit of €11.8–€12.2bn and approximately €10bn of free cash flow. [S1, pp. 1–4]

| Outcome | Nov. 9–Dec. 31, 2026 | Jan. 1–Nov. 8, 2027 | Implied full-2027 rate | P1 revenue |
|---|---:|---:|---:|---:|
| O1 | 6,335.69 | 37,462.70 | 43,826.56 | **43,798.39** |
| O2 | 6,335.69 | 36,578.41 | 42,792.05 | **42,914.10** |
| O3 | 6,335.69 | 36,143.33 | 42,283.06 | **42,479.02** |
| O4 | 6,335.69 | 35,459.81 | 41,483.43 | **41,795.50** |
| O5 | 6,335.69 | 33,534.06 | 39,230.55 | **39,869.75** |

The latest balance sheet is September 30, 2026. No public balance-sheet reconciliation exists for October 1–November 8. Those pre-valuation cash flows are not counted as future receipts; September 30 debt, liquidity and invested capital are used as valuation-date proxies. Undisclosed post-quarter spending is not estimated. TechWolf’s undisclosed purchase terms are captured prospectively in other reinvestment, not as a separate balance adjustment.

### O1 period-1 check

| Line | O1 forecast | Guidance/reference | Q3 annualized run rate | Management target or signed arrangement |
|---|---:|---:|---:|---|
| Revenue | 43,798.39 | 40,700.80 derived FY2026 reference | 41,080 | Revenue growth to accelerate in 2027 |
| Operating margin | 29.50% | 29.48% midpoint implied from profit guidance | 29.50% non-IFRS | Opex growth at 80%–90% of revenue growth |
| Capex | 1,007.36 | Not guided | 668 | AWS rollout through 2028; no disclosed financial commitment |
| D&A | 1,401.55 | Not guided | 1,332 | No quantified target |
| Tax rate | 28.50% | Approximately 29% | 25.80% non-IFRS | Approximately 29% |

### O2 period-1 check

| Line | O2 forecast | Guidance/reference | Q3 annualized run rate | Management target or signed arrangement |
|---|---:|---:|---:|---|
| Revenue | 42,914.10 | 40,700.80 | 41,080 | Revenue growth to accelerate in 2027 |
| Operating margin | 28.50% | 29.48% | 29.50% | Opex growth at 80%–90% of revenue growth |
| Capex | 858.28 | Not guided | 668 | AWS rollout; no disclosed economics |
| D&A | 1,373.25 | Not guided | 1,332 | No quantified target |
| Tax rate | 29.00% | Approximately 29% | 25.80% | Approximately 29% |

### O3 period-1 check

| Line | O3 forecast | Guidance/reference | Q3 annualized run rate | Management target or signed arrangement |
|---|---:|---:|---:|---|
| Revenue | 42,479.02 | 40,700.80 | 41,080 | Acceleration target retained, but at high delivery cost |
| Operating margin | 26.50% | 29.48% | 29.50% | AI/cloud delivery and adoption spending overwhelm savings |
| Capex | 1,189.41 | Not guided | 668 | Infrastructure and adoption investment |
| D&A | 1,444.29 | Not guided | 1,332 | No quantified target |
| Tax rate | 29.00% | Approximately 29% | 25.80% | Approximately 29% |

### O4 period-1 check

| Line | O4 forecast | Guidance/reference | Q3 annualized run rate | Management target or signed arrangement |
|---|---:|---:|---:|---|
| Revenue | 41,795.50 | 40,700.80 | 41,080 | Company acceleration target is missed after P3 |
| Operating margin | 25.00% | 29.48% | 29.50% | No company target for an erosion path |
| Capex | 752.32 | Not guided | 668 | Maintenance and transition spending |
| D&A | 1,337.46 | Not guided | 1,332 | No quantified target |
| Tax rate | 29.00% | Approximately 29% | 25.80% | Approximately 29% |

### O5 period-1 check

| Line | O5 forecast | Guidance/reference | Q3 annualized run rate | Management target or signed arrangement |
|---|---:|---:|---:|---|
| Revenue | 39,869.75 | 40,700.80 | 41,080 | Management target is superseded by the distress mechanism |
| Operating margin | 20.00% | 29.48% | 29.50% | Severe pre-default impairment |
| Capex | 1,196.09 | Not guided | 668 | Attempted remediation and continuity investment |
| D&A | 1,275.83 | Not guided | 1,332 | No quantified target |
| Tax rate | 29.00% | Approximately 29% | 25.80% | Approximately 29% |

### Required deviation explanations

- O1–O4 revenue is 7.61%, 5.44%, 4.37% and 2.69% above the FY2026 reference, respectively. The comparison is not like-for-like: P1 consists predominantly of 2027, for which management expects acceleration. None is more than 10% from the Q3 annualized run rate.
- O3, O4 and O5 operating margins are 10.17%, 15.25% and 32.20% below the Q3 reference. These are the defining cost-conversion, interface-loss and distress mechanisms.
- Capex is 50.80%, 28.49%, 78.06%, 12.62% and 79.06% above the Q3 annualized rate in O1–O5. Q3’s run rate is below the 2021–2025 historical ratios; O1–O3 restore investment for AI, data, cloud capacity and adoption, O4 retains necessary maintenance, and O5 reflects attempted remediation.
- P1 tax is 10.47%–12.40% above Q3’s non-IFRS rate but matches the approximately 29% management guide. One quarter’s tax rate is not treated as sustainable.

## Owner-cash bridges

Each row uses unrounded amounts:

`NI attributable to common + D&A − capex − WC investment − other reinvestment + net borrowing = owner cash.`

| Outcome, P1 | NI common | D&A | Capex | WC investment | Other reinvestment | Net borrowing | Owner cash |
|---|---:|---:|---:|---:|---:|---:|---:|
| O1 | 8,950.31 | 1,401.55 | (1,007.36) | (220.57) | (1,751.94) | 304.98 | **7,676.97** |
| O2 | 8,402.72 | 1,373.25 | (858.28) | (176.36) | (1,287.42) | 183.34 | **7,637.24** |
| O3 | 7,718.39 | 1,444.29 | (1,189.41) | (309.20) | (2,123.95) | 420.91 | **5,961.01** |
| O4 | 7,150.40 | 1,337.46 | (752.32) | (192.68) | (626.93) | 45.31 | **6,961.23** |
| O5 | 5,410.77 | 1,275.83 | (1,196.09) | (96.55) | (2,392.19) | 465.49 | **3,467.27** |

## Assumption register

“Fact” means reported, “derived” means reproduced from reported inputs, and “judgment” means a representative-path assumption.

| Assumption | Definition and units | Value and outcomes | Evidence | Uncertainty |
|---|---|---|---|---|
| Revenue opening point | TTM revenue streams, €m | Cloud 24,521; software/support 10,745; services 4,121 | Derived from S1 and S3 | TTM ends six weeks before valuation |
| Normalized EBIT reference | EBIT after removing settled Teradata and restructuring, but retaining SBC/acquisition charges | 28.15% | Derived above from S1/S3 | Incomplete interim detail for other termination costs |
| Revenue formula | Prior revenue × `(1+price)×(1+volume)` | All outcomes | Calculation convention | SAP does not publish price/volume bridges |
| Price | Annual percentage | O1 cloud 4% fading to 3%; O2 3.5% to 3%; O3 3%; O4 2% to 1%; software/services generally 1%–3% | Judgment constrained by switching-cost moat and EC/Data Act erosion [S6, S9] | Actual renewals and concessions undisclosed |
| Volume | Migration, workloads, seats or attrition | Residual shown in each driver schedule | Judgment constrained by backlog, maintenance deadlines and outcome mechanism [S1, S6] | No cohort retention disclosure |
| Operating margin | EBIT/revenue after SBC | Outcome-specific schedules | 28.15% normalized TTM reference; cloud-margin and efficiency evidence [S1, S2] | AI compute, support substitution and acquisitions |
| SBC | Expense/revenue; already inside EBIT and NI | O1 4.0%→3.0%; O2 4.0%→3.2%; O3 4.5%→4.0%; O4 5.0%→4.5%; O5 5% before failure | 2021–2025 range 4.61%–7.11%; TTM 3.92% [S1, S3] | Mix and award valuation |
| Tax | Tax/PBT | O1 28.5%→27%; O2 29%→28%; O3 29%; O4 29%→30%; O5 29% before loss | Approximately 29% guide; TTM 27.90% [S1] | Jurisdiction mix and Pillar Two |
| D&A | D&A/revenue | O1 3.2%→2.5%; O2 3.2%→2.6%; O3 3.4%→3%; O4 3.2%→2.5% | 2021–2025 5.70%→3.56%; TTM 3.25% [S1, S3] | Acquisition amortization |
| Capex | Capex/revenue | O1 2.3%→2%; O2 2%→1.8%; O3 2.8%→2.5%; O4 1.8%→1.5% | 2021–2025 2.60%, 2.97%, 2.52%, 2.33%, 2.01%; TTM 1.78% [S1, S3] | Hyperscaler accounting may shift cash between lines |
| Working capital | Share of annual revenue change | O1/O2 5%; O3 10%; O4 8%; O5 20% before event | Historical annual investment volatile from −1.74% to 1.83% of revenue [S1, S3] | Billing timing and migration credits |
| Other reinvestment | Cash acquisitions and identified reinvestment/revenue | O1 4%→3%; O2 3%; O3 5%→4%; O4 1.5%→1%; O5 6% before distress | TTM business combinations €1,831m, 4.65% of revenue; 2021–2025 cash acquisitions €4,695m [S1, S3] | Acquired revenue and returns undisclosed |
| Opening debt | Nominal financial debt | €8,550m | Fact, S1/S5 | Excludes lease liabilities |
| Opening invested capital | Equity + debt − liquidity | €46,461 + €8,550 − €10,763 = €44,248m | Derived, S1/S3 | Proxy rather than a detailed operating-asset ledger |
| Financing share `L` | Debt/invested capital | 19.322907%, O1–O4; O5 stops at default | Derived; A1/A+ stable ratings, undrawn covenant-free facility [S5] | Future lender appetite |
| Interest | Opening debt × annual rate | 3.23%, 3.50%, 4.00%, then 4.50% | 3.23% 2025 effective rate and 2027–2033 maturity schedule [S3, S5]; later rates judgment | Currency and credit spreads |
| Balance-sheet roll | End IC = opening IC + net investment; end debt = opening debt + net borrowing | Every period | Model identity | No acquisition purchase-accounting allocation |
| Minority claim | Share of after-tax PBT | 1% | Judgment near recent attributable-income relationship | Small effect |
| Excess assets | Excess liquidity plus equity investments | €6,763m + €6,574m = €13,337m | Liquidity and investments are facts; €4bn operating minimum is a judgment [S1, S3] | Equity securities are mostly Level 3 and latest exact amount is Dec. 2025 |
| Shares | Diluted denominator | 1,157m, constant | Q3 diluted weighted average [S1, p. 8] | Exact November spot reconciliation unavailable |
| Terminal growth | Nominal growth after P10 | O1 3%; O2 2.5%; O3 2%; O4 0% | Judgment around ECB’s 2% objective [S10] | Currency, mix and erosion |
| O5 recovery | Common value following default | Zero; excess assets consumed | Judgment; common is junior to debt and operating claims | Asset-sale evidence insufficient |

## O1 — AI Data Flywheel

The central O1 path converts Premium AI and BDC into paid demand, while the embedded-workload switching-cost moat preserves renewals and pricing. Paid AI reaches 10% in P4; owner-cash margin first exceeds 21% in P5; the complete two-period test passes in P6.

### Revenue drivers

Percentages are price/volume.

| P | Cloud | Software/support | Services |
|---|---:|---:|---:|
| 1 | 4.00 / 17.31 | 2.00 / −9.80 | 3.00 / −5.83 |
| 2 | 4.00 / 15.38 | 2.00 / −11.76 | 3.00 / −4.85 |
| 3 | 4.00 / 12.50 | 2.00 / −10.78 | 3.00 / −2.91 |
| 4 | 4.00 / 9.62 | 2.00 / −8.82 | 3.00 / −0.97 |
| 5 | 4.00 / 7.69 | 2.00 / −6.86 | 3.00 / 0.00 |
| 6 | 3.00 / 6.80 | 2.00 / −5.88 | 3.00 / 0.00 |
| 7 | 3.00 / 5.83 | 2.00 / −4.90 | 3.00 / 0.00 |
| 8 | 3.00 / 4.85 | 2.00 / −3.92 | 3.00 / 0.00 |
| 9 | 3.00 / 3.88 | 2.00 / −3.92 | 3.00 / −0.97 |
| 10 | 3.00 / 1.94 | 2.00 / −3.92 | 3.00 / −1.94 |

### Income schedule

| P | End | Cloud | Software | Services | Revenue | EBIT margin | EBIT | Interest | Tax | NI common |
|---|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2027-11-08 | 29,915.62 | 9,885.40 | 3,997.37 | 43,798.39 | 29.50% | 12,920.53 | 276.17 | 3,603.64 | 8,950.31 |
| 2 | 2028-11-08 | 35,898.74 | 8,896.86 | 3,917.42 | 48,713.03 | 30.50% | 14,857.47 | 309.92 | 4,073.31 | 10,369.49 |
| 3 | 2029-11-08 | 42,001.53 | 8,096.14 | 3,917.42 | 54,015.10 | 31.50% | 17,014.76 | 367.77 | 4,577.92 | 11,948.37 |
| 4 | 2030-11-08 | 47,881.74 | 7,529.41 | 3,995.77 | 59,406.93 | 32.50% | 19,307.25 | 430.14 | 5,096.82 | 13,642.49 |
| 5 | 2031-11-08 | 53,627.55 | 7,152.94 | 4,115.64 | 64,896.14 | 33.50% | 21,740.21 | 447.46 | 5,749.04 | 15,388.27 |
| 6 | 2032-11-08 | 58,990.31 | 6,866.82 | 4,239.11 | 70,096.25 | 34.00% | 23,832.72 | 465.08 | 6,309.26 | 16,887.79 |
| 7 | 2033-11-08 | 64,299.44 | 6,660.82 | 4,366.29 | 75,326.54 | 34.50% | 25,987.66 | 483.80 | 6,886.04 | 18,431.64 |
| 8 | 2034-11-08 | 69,443.39 | 6,527.60 | 4,497.28 | 80,468.27 | 35.00% | 28,163.89 | 503.11 | 7,468.41 | 19,990.45 |
| 9 | 2035-11-08 | 74,304.43 | 6,397.05 | 4,587.22 | 85,288.70 | 35.00% | 29,851.05 | 523.53 | 7,918.43 | 21,194.99 |
| 10 | 2036-11-08 | 78,019.65 | 6,269.11 | 4,633.09 | 88,921.85 | 35.00% | 31,122.65 | 544.17 | 8,256.19 | 22,099.07 |

### Owner cash and operating balance sheet

| P | SBC | D&A | Capex | WC inv. | Other reinv. | Net borrow | Owner cash | OCF margin | Debt | Owner IC | Total IC |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 1,751.94 | 1,401.55 | 1,007.36 | 220.57 | 1,751.94 | 304.98 | 7,676.97 | 17.53% | 8,854.98 | 36,971.34 | 45,826.32 |
| 2 | 1,899.81 | 1,510.10 | 1,120.40 | 245.73 | 1,899.81 | 339.28 | 8,952.94 | 18.38% | 9,194.26 | 38,387.90 | 47,582.16 |
| 3 | 2,052.57 | 1,620.45 | 1,188.33 | 265.10 | 2,052.57 | 364.34 | 10,427.16 | 19.30% | 9,558.60 | 39,909.11 | 49,467.71 |
| 4 | 2,198.06 | 1,722.80 | 1,306.95 | 269.59 | 2,138.65 | 384.99 | 12,035.09 | 20.26% | 9,943.59 | 41,516.52 | 51,460.10 |
| 5 | 2,336.26 | 1,817.09 | 1,362.82 | 274.46 | 2,206.47 | 391.61 | 13,753.22 | 21.19% | 10,335.20 | 43,151.56 | 53,486.76 |
| 6 | 2,453.37 | 1,892.60 | 1,472.02 | 260.01 | 2,313.18 | 415.95 | 15,151.14 | 21.61% | 10,751.14 | 44,888.22 | 55,639.36 |
| 7 | 2,561.10 | 1,958.49 | 1,506.53 | 261.51 | 2,410.45 | 428.97 | 16,640.60 | 22.09% | 11,180.11 | 46,679.26 | 57,859.37 |
| 8 | 2,655.45 | 2,011.71 | 1,609.37 | 257.09 | 2,494.52 | 453.95 | 18,095.14 | 22.49% | 11,634.06 | 48,574.57 | 60,208.63 |
| 9 | 2,729.24 | 2,132.22 | 1,705.77 | 241.02 | 2,558.66 | 458.58 | 19,280.33 | 22.61% | 12,092.64 | 50,489.23 | 62,581.87 |
| 10 | 2,667.66 | 2,223.05 | 1,778.44 | 181.66 | 2,667.66 | 464.66 | 20,159.02 | 22.67% | 12,557.30 | 52,429.28 | 64,986.57 |

### Partition tests

`D` = distress; `I` = external-interface condition; `E` = cumulative erosion pass; `CC` = identified cost cause; `C` = cumulative cost pass; `R` = retention proof; `A` = cumulative AI pass.

| P | D | I | Recurring growth | E | CC | OCF margin | C | Paid AI | R | A |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 0 | 0 | 12.86% | 0 | 0 | 17.53% | 0 | 2% | 0 | 0 |
| 2 | 0 | 0 | 12.55% | 0 | 0 | 18.38% | 0 | 5% | 0 | 0 |
| 3 | 0 | 0 | 11.84% | 0 | 0 | 19.30% | 0 | 8% | 0 | 0 |
| 4 | 0 | 0 | 10.61% | 0 | 0 | 20.26% | 0 | 10% | 1 | 0 |
| 5 | 0 | 0 | 9.69% | 0 | 0 | 21.19% | 0 | 12% | 1 | 0 |
| 6 | 0 | 0 | 8.35% | 0 | 0 | 21.61% | 0 | 14% | 1 | **1** |
| 7 | 0 | 0 | 7.75% | 0 | 0 | 22.09% | 0 | 16% | 1 | 1 |
| 8 | 0 | 0 | 7.06% | 0 | 0 | 22.49% | 0 | 18% | 1 | 1 |
| 9 | 0 | 0 | 6.23% | 0 | 0 | 22.61% | 0 | 20% | 1 | 1 |
| 10 | 0 | 0 | 4.45% | 0 | 0 | 22.67% | 0 | 22% | 1 | 1 |

### Terminal and valuation

| Terminal-year item | Amount |
|---|---:|
| Revenue | 91,589.51 |
| Growth `g` | 3.00% |
| EBIT margin | 35.00% |
| D&A / capex | 2,289.74 / 1,831.79 |
| WC / other reinvestment | 133.38 / 2,747.69 |
| Net investment / net borrowing | 2,423.12 / 468.22 |
| Owner cash | 20,803.82 |
| Reinvestment rate | 10.35% |
| Implied return on new capital | **28.97%** |
| Balance-sheet ROIC | **36.30%** |

The 28.97% incremental return and 36.30% balance-sheet ROIC exceed `r` and the TTM 17.36% ROIC proxy. They are supported only by the structural embedded-workload switching-cost moat: retained workloads permit capital-light pricing and cross-selling. AI itself was not classified as a moat. This is therefore O1’s most aggressive terminal assumption and its principal valuation uncertainty. Growth fades to 4.26% by P10, within 1.26 points of `g`.

| Valuation | €m or €/ADS |
|---|---:|
| PV P1–P10 | 84,441.91 |
| PV terminal value | 144,216.72 |
| Operating equity value | 228,658.62 |
| Excess assets | 13,337.00 |
| Unfloored/floored equity value | 241,995.62 |
| **Per ADS** | **209.16** |
| Net borrowing set to zero | **205.23** |
| P5 ratios held through P10 | 224.86 |
| `r − 100 bp` | 252.14 |
| `r + 100 bp` | 178.51 |

## O2 — Suite Migration Harvest

O2 is the residual migration path. Cloud replaces support, but paid AI reaches only 9% by P10 and no independent retention proof emerges. Owner-cash margin remains between the O3 and O1 thresholds.

### Revenue drivers

| P | Cloud | Software/support | Services |
|---|---:|---:|---:|
| 1 | 3.50 / 14.98 | 2.00 / −10.78 | 2.50 / −6.34 |
| 2 | 3.50 / 13.04 | 2.00 / −12.75 | 2.50 / −5.37 |
| 3 | 3.50 / 10.14 | 2.00 / −11.76 | 2.50 / −4.39 |
| 4 | 3.50 / 7.25 | 2.00 / −9.80 | 2.50 / −2.44 |
| 5 | 3.50 / 5.31 | 2.00 / −7.84 | 2.50 / −1.46 |
| 6 | 3.00 / 4.85 | 2.00 / −6.86 | 2.50 / −0.49 |
| 7 | 3.00 / 3.88 | 2.00 / −5.88 | 2.50 / −0.49 |
| 8 | 3.00 / 2.91 | 2.00 / −4.90 | 2.50 / −0.49 |
| 9 | 3.00 / 1.94 | 2.00 / −3.92 | 2.50 / −0.49 |
| 10 | 3.00 / 0.97 | 2.00 / −3.92 | 2.50 / −1.46 |

### Income schedule

| P | End | Cloud | Software | Services | Revenue | EBIT margin | EBIT | Interest | Tax | NI common |
|---|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2027-11-08 | 29,179.99 | 9,777.95 | 3,956.16 | 42,914.10 | 28.50% | 12,230.52 | 276.17 | 3,466.76 | 8,402.72 |
| 2 | 2028-11-08 | 34,140.59 | 8,702.38 | 3,837.48 | 46,680.44 | 29.20% | 13,630.69 | 305.67 | 3,797.63 | 9,432.12 |
| 3 | 2029-11-08 | 38,920.27 | 7,832.14 | 3,760.73 | 50,513.13 | 30.00% | 15,153.94 | 357.64 | 4,142.96 | 10,546.80 |
| 4 | 2030-11-08 | 43,201.50 | 7,205.57 | 3,760.73 | 54,167.79 | 30.50% | 16,521.18 | 412.36 | 4,510.47 | 11,482.36 |
| 5 | 2031-11-08 | 47,089.64 | 6,773.23 | 3,798.33 | 57,661.20 | 31.00% | 17,874.97 | 423.37 | 4,886.45 | 12,439.50 |
| 6 | 2032-11-08 | 50,856.81 | 6,434.57 | 3,874.30 | 61,165.68 | 31.20% | 19,083.69 | 434.92 | 5,221.66 | 13,292.85 |
| 7 | 2033-11-08 | 54,416.78 | 6,177.19 | 3,951.79 | 64,545.76 | 31.40% | 20,267.37 | 447.61 | 5,549.53 | 14,127.52 |
| 8 | 2034-11-08 | 57,681.79 | 5,991.87 | 4,030.82 | 67,704.48 | 31.50% | 21,326.91 | 460.87 | 5,842.49 | 14,873.32 |
| 9 | 2035-11-08 | 60,565.88 | 5,872.04 | 4,111.44 | 70,549.35 | 31.50% | 22,223.05 | 475.19 | 6,089.40 | 15,501.87 |
| 10 | 2036-11-08 | 62,988.51 | 5,754.59 | 4,152.55 | 72,895.66 | 31.50% | 22,962.13 | 489.92 | 6,292.22 | 16,018.19 |

### Owner cash and operating balance sheet

| P | SBC | D&A | Capex | WC inv. | Other reinv. | Net borrow | Owner cash | OCF margin | Debt | Owner IC | Total IC |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 1,716.56 | 1,373.25 | 858.28 | 176.36 | 1,287.42 | 183.34 | 7,637.24 | 17.80% | 8,733.34 | 36,463.47 | 45,196.81 |
| 2 | 1,820.54 | 1,447.09 | 933.61 | 188.32 | 1,400.41 | 207.77 | 8,564.64 | 18.35% | 8,941.11 | 37,330.95 | 46,272.05 |
| 3 | 1,919.50 | 1,515.39 | 959.75 | 191.63 | 1,515.39 | 222.48 | 9,617.90 | 19.04% | 9,163.59 | 38,259.85 | 47,423.44 |
| 4 | 2,004.21 | 1,570.87 | 1,029.19 | 182.73 | 1,625.03 | 244.65 | 10,460.92 | 19.31% | 9,408.23 | 39,281.30 | 48,689.53 |
| 5 | 2,075.80 | 1,614.51 | 1,037.90 | 174.67 | 1,729.84 | 256.59 | 11,368.20 | 19.72% | 9,664.82 | 40,352.60 | 50,017.42 |
| 6 | 2,140.80 | 1,651.47 | 1,100.98 | 175.22 | 1,834.97 | 282.06 | 12,115.20 | 19.81% | 9,946.88 | 41,530.25 | 51,477.12 |
| 7 | 2,194.56 | 1,742.74 | 1,161.82 | 169.00 | 1,936.37 | 294.57 | 12,897.63 | 19.98% | 10,241.45 | 42,760.14 | 53,001.59 |
| 8 | 2,234.25 | 1,760.32 | 1,218.68 | 157.94 | 2,031.13 | 318.33 | 13,544.22 | 20.00% | 10,559.78 | 44,089.24 | 54,649.02 |
| 9 | 2,257.58 | 1,834.28 | 1,269.89 | 142.24 | 2,116.48 | 327.39 | 14,134.94 | 20.04% | 10,887.17 | 45,456.18 | 56,343.35 |
| 10 | 2,332.66 | 1,895.29 | 1,312.12 | 117.32 | 2,186.87 | 332.55 | 14,629.72 | 20.07% | 11,219.73 | 46,844.65 | 58,064.37 |

### Partition tests

| P | D | I | Recurring growth | E | CC | OCF margin | C | Paid AI | R | A |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 0 | 0 | 10.47% | 0 | 0 | 17.80% | 0 | 1% | 0 | 0 |
| 2 | 0 | 0 | 9.97% | 0 | 0 | 18.35% | 0 | 2% | 0 | 0 |
| 3 | 0 | 0 | 9.13% | 0 | 0 | 19.04% | 0 | 3% | 0 | 0 |
| 4 | 0 | 0 | 7.82% | 0 | 0 | 19.31% | 0 | 4% | 0 | 0 |
| 5 | 0 | 0 | 6.86% | 0 | 0 | 19.72% | 0 | 5% | 0 | 0 |
| 6 | 0 | 0 | 6.37% | 0 | 0 | 19.81% | 0 | 6% | 0 | 0 |
| 7 | 0 | 0 | 5.76% | 0 | 0 | 19.98% | 0 | 7% | 0 | 0 |
| 8 | 0 | 0 | 5.08% | 0 | 0 | 20.00% | 0 | 8% | 0 | 0 |
| 9 | 0 | 0 | 4.34% | 0 | 0 | 20.04% | 0 | 8% | 0 | 0 |
| 10 | 0 | 0 | 3.47% | 0 | 0 | 20.07% | 0 | 9% | 0 | 0 |

### Terminal and valuation

| Terminal-year item | Amount |
|---|---:|
| Revenue | 74,718.05 |
| Growth `g` | 2.50% |
| EBIT margin | 31.50% |
| D&A / capex | 1,942.67 / 1,344.92 |
| WC / other reinvestment | 91.12 / 2,241.54 |
| Net investment / net borrowing | 1,734.92 / 335.24 |
| Owner cash | 15,017.03 |
| Reinvestment rate | 10.24% |
| Implied return on new capital | **24.42%** |
| Balance-sheet ROIC | **29.34%** |

Returns exceed `r` and history because embedded workloads continue to support pricing and retention with limited incremental tangible capital. The contractual part of this moat is weakened through July 2036; the terminal assumption relies only on the remaining technical and operational switching costs, not the EC-restricted contract terms or AI product merit. P10 revenue growth is 3.33%, within one point of `g`.

| Valuation | €m or €/ADS |
|---|---:|
| PV P1–P10 | 69,998.54 |
| PV terminal value | 96,166.82 |
| Operating equity value | 166,165.36 |
| Excess assets | 13,337.00 |
| Unfloored/floored equity value | 179,502.36 |
| **Per ADS** | **155.14** |
| Net borrowing set to zero | **152.51** |
| P5 ratios held through P10 | 165.26 |
| `r − 100 bp` | 182.65 |
| `r + 100 bp` | 134.98 |

## O3 — Costly Cloud Conversion

Cloud demand survives, but compute, adoption support, infrastructure, incentives and acquisitions consume the economics. Owner-cash margin is below 16% in P3 and P4; the first permissible two-period cost pass is P4.

### Revenue drivers

| P | Cloud | Software/support | Services |
|---|---:|---:|---:|
| 1 | 3.00 / 14.56 | 2.00 / −11.76 | 2.00 / −7.84 |
| 2 | 3.00 / 12.62 | 2.00 / −13.73 | 2.00 / −6.86 |
| 3 | 3.00 / 9.71 | 2.00 / −12.75 | 2.00 / −5.88 |
| 4 | 3.00 / 6.80 | 2.00 / −10.78 | 2.00 / −4.90 |
| 5 | 3.00 / 4.85 | 2.00 / −8.82 | 2.00 / −3.92 |
| 6 | 3.00 / 3.88 | 2.00 / −7.84 | 2.00 / −2.94 |
| 7 | 3.00 / 2.91 | 2.00 / −6.86 | 2.00 / −1.96 |
| 8 | 3.00 / 1.94 | 2.00 / −5.88 | 2.00 / −0.98 |
| 9 | 3.00 / 0.97 | 2.00 / −4.90 | 2.00 / −0.98 |
| 10 | 3.00 / 0.49 | 2.00 / −3.92 | 2.00 / −0.98 |

### Income schedule

| P | End | Cloud | Software | Services | Revenue | EBIT margin | EBIT | Interest | Tax | NI common |
|---|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2027-11-08 | 28,934.78 | 9,670.50 | 3,873.74 | 42,479.02 | 26.50% | 11,256.94 | 276.17 | 3,184.42 | 7,718.39 |
| 2 | 2028-11-08 | 33,564.34 | 8,510.04 | 3,680.05 | 45,754.44 | 25.00% | 11,438.61 | 313.98 | 3,226.14 | 7,819.50 |
| 3 | 2029-11-08 | 37,927.71 | 7,573.94 | 3,532.85 | 49,034.50 | 24.00% | 11,768.28 | 377.28 | 3,303.39 | 8,006.73 |
| 4 | 2030-11-08 | 41,720.48 | 6,892.28 | 3,426.87 | 52,039.63 | 23.00% | 11,969.11 | 446.91 | 3,341.44 | 8,098.96 |
| 5 | 2031-11-08 | 45,058.12 | 6,409.82 | 3,358.33 | 54,826.27 | 23.00% | 12,610.04 | 468.98 | 3,520.91 | 8,533.95 |
| 6 | 2032-11-08 | 48,212.19 | 6,025.23 | 3,324.74 | 57,562.16 | 23.50% | 13,527.11 | 490.95 | 3,780.49 | 9,163.12 |
| 7 | 2033-11-08 | 51,104.92 | 5,723.97 | 3,324.74 | 60,153.63 | 24.00% | 14,436.87 | 513.35 | 4,037.82 | 9,786.85 |
| 8 | 2034-11-08 | 53,660.16 | 5,495.01 | 3,357.99 | 62,513.17 | 24.00% | 15,003.16 | 536.00 | 4,195.48 | 10,168.97 |
| 9 | 2035-11-08 | 55,806.57 | 5,330.16 | 3,391.57 | 64,528.30 | 24.00% | 15,486.79 | 558.71 | 4,329.15 | 10,492.95 |
| 10 | 2036-11-08 | 57,759.80 | 5,223.56 | 3,425.49 | 66,408.85 | 24.00% | 15,938.12 | 580.10 | 4,453.83 | 10,795.16 |

### Owner cash and operating balance sheet

| P | SBC | D&A | Capex | WC inv. | Other reinv. | Net borrow | Owner cash | OCF margin | Debt | Owner IC | Total IC |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 1,911.56 | 1,444.29 | 1,189.41 | 309.20 | 2,123.95 | 420.91 | 5,961.01 | 14.03% | 8,970.91 | 37,455.37 | 46,426.28 |
| 2 | 2,058.95 | 1,555.65 | 1,326.88 | 327.54 | 2,287.72 | 461.14 | 5,894.15 | 12.88% | 9,432.05 | 39,380.72 | 48,812.77 |
| 3 | 2,157.52 | 1,618.14 | 1,422.00 | 328.01 | 2,451.72 | 499.23 | 5,922.36 | 12.08% | 9,931.27 | 41,465.09 | 51,396.36 |
| 4 | 2,289.74 | 1,717.31 | 1,457.11 | 300.51 | 2,497.90 | 490.46 | 6,051.20 | 11.63% | 10,421.73 | 43,512.85 | 53,934.58 |
| 5 | 2,357.53 | 1,754.44 | 1,480.31 | 278.66 | 2,522.01 | 488.20 | 6,495.61 | 11.85% | 10,909.93 | 45,551.19 | 56,461.12 |
| 6 | 2,475.17 | 1,841.99 | 1,554.18 | 273.59 | 2,590.30 | 497.77 | 7,084.81 | 12.31% | 11,407.70 | 47,629.49 | 59,037.20 |
| 7 | 2,526.45 | 1,864.76 | 1,563.99 | 259.15 | 2,646.76 | 503.39 | 7,685.10 | 12.78% | 11,911.09 | 49,731.24 | 61,642.34 |
| 8 | 2,563.04 | 1,875.40 | 1,625.34 | 235.95 | 2,625.55 | 504.61 | 8,062.12 | 12.90% | 12,415.70 | 51,838.09 | 64,253.79 |
| 9 | 2,581.13 | 1,935.85 | 1,613.21 | 201.51 | 2,581.13 | 475.34 | 8,508.29 | 13.19% | 12,891.04 | 53,822.75 | 66,713.79 |
| 10 | 2,656.35 | 1,992.27 | 1,660.22 | 188.05 | 2,656.35 | 485.46 | 8,768.25 | 13.20% | 13,376.51 | 55,849.65 | 69,226.16 |

### Partition tests

| P | D | I | Recurring growth | E | CC | OCF margin | C | Paid AI | R | A |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 0 | 0 | 9.47% | 0 | 1 | 14.03% | 0 | 2% | 0 | 0 |
| 2 | 0 | 0 | 8.99% | 0 | 1 | 12.88% | 0 | 4% | 0 | 0 |
| 3 | 0 | 0 | 8.15% | 0 | 1 | 12.08% | 0 | 6% | 0 | 0 |
| 4 | 0 | 0 | 6.84% | 0 | 1 | 11.63% | **1** | 8% | 1 | 0 |
| 5 | 0 | 0 | 5.87% | 0 | 1 | 11.85% | 1 | 10% | 1 | 0 |
| 6 | 0 | 0 | 5.38% | 0 | 1 | 12.31% | 1 | 11% | 1 | 0 |
| 7 | 0 | 0 | 4.78% | 0 | 1 | 12.78% | 1 | 12% | 1 | 0 |
| 8 | 0 | 0 | 4.09% | 0 | 1 | 12.90% | 1 | 13% | 1 | 0 |
| 9 | 0 | 0 | 3.35% | 0 | 1 | 13.19% | 1 | 14% | 1 | 0 |
| 10 | 0 | 0 | 3.02% | 0 | 1 | 13.20% | 1 | 15% | 1 | 0 |

### Terminal and valuation

| Terminal-year item | Amount |
|---|---:|
| Revenue | 67,737.02 |
| Growth `g` | 2.00% |
| EBIT margin | 24.00% |
| D&A / capex | 2,032.11 / 1,693.43 |
| WC / other reinvestment | 132.82 / 2,709.48 |
| Net investment / net borrowing | 2,503.61 / 483.77 |
| Owner cash | 8,984.02 |
| Reinvestment rate | 21.69% |
| Implied return on new capital | **9.22%** |
| Balance-sheet ROIC | **16.96%** |

The incremental return is approximately `r`; no durable excess-return assumption is needed. P10 growth is 2.91%, within one point of `g`.

| Valuation | €m or €/ADS |
|---|---:|
| PV P1–P10 | 43,482.73 |
| PV terminal value | 53,457.78 |
| Operating equity value | 96,940.51 |
| Excess assets | 13,337.00 |
| Unfloored/floored equity value | 110,277.51 |
| **Per ADS** | **95.31** |
| Net borrowing set to zero | **91.27** |
| P5 ratios held through P10 | 95.31 |
| `r − 100 bp` | 109.99 |
| `r + 100 bp` | 84.32 |

## O4 — Agent Interface Erosion

The path initially retains the Weigh-stage 4%–8% revenue-growth range. External interfaces become material in P4, recurring cloud-and-software revenue contracts in P4 and P5, and the ordered O4 test passes in P5. The raw O3 cost test passes one period earlier, but interface-driven demand loss has priority.

### Revenue drivers

| P | Cloud | Software/support | Services |
|---|---:|---:|---:|
| 1 | 2.00 / 11.76 | 1.00 / −8.91 | 1.00 / −4.95 |
| 2 | 2.00 / 9.80 | 1.00 / −10.89 | 1.00 / −5.94 |
| 3 | 2.00 / 7.84 | 1.00 / −12.87 | 1.00 / −6.93 |
| 4 | 1.00 / −0.99 | 1.00 / −18.81 | 1.00 / −8.91 |
| 5 | 1.00 / −2.97 | 1.00 / −15.84 | 1.00 / −6.93 |
| 6 | 1.00 / −1.98 | 1.00 / −12.87 | 1.00 / −4.95 |
| 7 | 1.00 / −0.99 | 1.00 / −10.89 | 1.00 / −2.97 |
| 8 | 1.00 / 0.00 | 1.00 / −8.91 | 1.00 / −0.99 |
| 9 | 1.00 / 0.99 | 1.00 / −6.93 | 1.00 / 0.00 |
| 10 | 1.00 / 0.99 | 1.00 / −5.94 | 1.00 / 0.00 |

### Income schedule

| P | End | Cloud | Software | Services | Revenue | EBIT margin | EBIT | Interest | Tax | NI common |
|---|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2027-11-08 | 27,953.94 | 9,885.40 | 3,956.16 | 41,795.50 | 25.00% | 10,448.88 | 276.17 | 2,950.09 | 7,150.40 |
| 2 | 2028-11-08 | 31,308.41 | 8,896.86 | 3,758.35 | 43,963.62 | 22.50% | 9,891.82 | 300.84 | 2,781.38 | 6,741.50 |
| 3 | 2029-11-08 | 34,439.25 | 7,829.24 | 3,532.85 | 45,801.34 | 20.00% | 9,160.27 | 345.83 | 2,556.19 | 6,195.67 |
| 4 | 2030-11-08 | 34,439.25 | 6,419.97 | 3,250.22 | 44,109.45 | 17.50% | 7,719.15 | 390.74 | 2,161.88 | 5,114.87 |
| 5 | 2031-11-08 | 33,750.47 | 5,456.98 | 3,055.21 | 42,262.66 | 15.50% | 6,550.71 | 389.94 | 1,848.23 | 4,269.41 |
| 6 | 2032-11-08 | 33,412.96 | 4,802.14 | 2,933.00 | 41,148.11 | 14.50% | 5,966.48 | 388.66 | 1,673.34 | 3,865.43 |
| 7 | 2033-11-08 | 33,412.96 | 4,321.93 | 2,874.34 | 40,609.23 | 14.00% | 5,685.29 | 387.88 | 1,589.22 | 3,671.10 |
| 8 | 2034-11-08 | 33,747.09 | 3,976.17 | 2,874.34 | 40,597.61 | 14.00% | 5,683.67 | 387.16 | 1,588.95 | 3,670.48 |
| 9 | 2035-11-08 | 34,422.04 | 3,737.60 | 2,903.08 | 41,062.72 | 14.00% | 5,748.78 | 387.15 | 1,608.49 | 3,715.61 |
| 10 | 2036-11-08 | 35,110.48 | 3,550.72 | 2,932.12 | 41,593.31 | 14.00% | 5,823.06 | 387.47 | 1,630.68 | 3,766.86 |

### Owner cash and operating balance sheet

| P | SBC | D&A | Capex | WC inv. | Other reinv. | Net borrow | Owner cash | OCF margin | Debt | Owner IC | Total IC |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2,089.78 | 1,337.46 | 752.32 | 192.68 | 626.93 | 45.31 | 6,961.23 | 16.66% | 8,595.31 | 35,887.17 | 44,482.48 |
| 2 | 2,198.18 | 1,362.87 | 791.35 | 173.45 | 659.45 | 50.51 | 6,530.63 | 14.85% | 8,645.81 | 36,098.04 | 44,743.85 |
| 3 | 2,290.07 | 1,374.04 | 778.62 | 147.02 | 641.22 | 37.26 | 6,040.11 | 13.19% | 8,683.07 | 36,253.60 | 44,936.67 |
| 4 | 2,161.36 | 1,279.17 | 749.86 | −135.35 | 573.42 | −17.63 | 5,188.48 | 11.76% | 8,665.44 | 36,179.99 | 44,845.43 |
| 5 | 2,028.61 | 1,183.35 | 676.20 | −147.74 | 507.15 | −28.55 | 4,388.61 | 10.38% | 8,636.89 | 36,060.79 | 44,697.69 |
| 6 | 1,933.96 | 1,111.00 | 658.37 | −89.16 | 452.63 | −17.23 | 3,937.36 | 9.57% | 8,619.66 | 35,988.86 | 44,608.52 |
| 7 | 1,868.02 | 1,055.84 | 609.14 | −43.11 | 406.09 | −16.18 | 3,738.65 | 9.21% | 8,603.49 | 35,921.32 | 44,524.80 |
| 8 | 1,826.89 | 1,014.94 | 608.96 | −0.93 | 405.98 | −0.18 | 3,671.23 | 9.04% | 8,603.31 | 35,920.57 | 44,523.87 |
| 9 | 1,847.82 | 1,026.57 | 615.94 | 37.21 | 410.63 | 7.19 | 3,685.59 | 8.98% | 8,610.50 | 35,950.59 | 44,561.08 |
| 10 | 1,871.70 | 1,039.83 | 623.90 | 42.45 | 415.93 | 8.20 | 3,732.62 | 8.97% | 8,618.70 | 35,984.83 | 44,603.53 |

### Partition tests

| P | D | I | Recurring growth | E | CC | OCF margin | C | Paid AI | R | A |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 0 | 0 | 7.30% | 0 | 0 | 16.66% | 0 | 1% | 0 | 0 |
| 2 | 0 | 0 | 6.25% | 0 | 0 | 14.85% | 0 | 2% | 0 | 0 |
| 3 | 0 | 0 | 5.13% | 0 | 1 | 13.19% | 0 | 3% | 0 | 0 |
| 4 | 0 | 1 | −3.33% | 0 | 1 | 11.76% | **1** | 3% | 0 | 0 |
| 5 | 0 | 1 | −4.04% | **1** | 1 | 10.38% | 1 | 3% | 0 | 0 |
| 6 | 0 | 1 | −2.53% | 1 | 1 | 9.57% | 1 | 3% | 0 | 0 |
| 7 | 0 | 1 | −1.26% | 1 | 1 | 9.21% | 1 | 2% | 0 | 0 |
| 8 | 0 | 1 | −0.03% | 1 | 1 | 9.04% | 1 | 2% | 0 | 0 |
| 9 | 0 | 1 | 1.16% | 1 | 1 | 8.98% | 1 | 2% | 0 | 0 |
| 10 | 0 | 1 | 1.31% | 1 | 1 | 8.97% | 1 | 2% | 0 | 0 |

### Terminal and valuation

| Terminal-year item | Amount |
|---|---:|
| Revenue | 41,593.31 |
| Growth `g` | 0.00% |
| EBIT margin | 14.00% |
| D&A / capex | 1,039.83 / 623.90 |
| WC / other reinvestment | 0 / 415.93 |
| Net investment / net borrowing | 0 / 0 |
| Owner cash | 3,766.61 |
| Reinvestment rate / implied new-capital return | 0% / 0% |
| Balance-sheet ROIC | **9.15%** |

The terminal ROIC is approximately `r`, so no continuing moat premium is assumed. The structural switching-cost moat is largely offset by interface abstraction and module loss; terminal growth is zero.

| Valuation | €m or €/ADS |
|---|---:|
| PV P1–P10 | 32,510.26 |
| PV terminal value | 17,464.95 |
| Operating equity value | 49,975.21 |
| Excess assets | 13,337.00 |
| Unfloored/floored equity value | 63,312.21 |
| **Per ADS** | **54.72** |
| Net borrowing set to zero | **54.68** |
| P5 ratios held through P10 | 54.02 |
| `r − 100 bp` | 59.33 |
| `r + 100 bp` | 51.00 |

## O5 — Terminal Distress

O5 assumes a severe deterioration beginning in P1, loss of ordinary funding and default/restructuring in P3. Common recovery is zero, and excess assets are consumed by operating losses, remediation and senior claims. Owners nevertheless receive positive P1–P2 cash before the event; P3’s loss reduces but does not eliminate its present value.

### Revenue drivers through default

| P | Cloud | Software/support | Services |
|---|---:|---:|---:|
| 1 | 1.00 / 3.96 | 1.00 / −5.94 | 0.00 / −5.00 |
| 2 | 1.00 / −15.84 | 1.00 / −20.79 | 0.00 / −20.00 |
| 3 | 1.00 / −60.40 | 1.00 / −70.30 | 0.00 / −80.00 |

### Income schedule

| P | End | Cloud | Software | Services | Revenue | EBIT margin | EBIT | Interest | Tax | NI common |
|---|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2027-11-08 | 25,747.05 | 10,207.75 | 3,914.95 | 39,869.75 | 20.00% | 7,973.95 | 276.17 | 2,232.36 | 5,410.77 |
| 2 | 2028-11-08 | 21,884.99 | 8,166.20 | 3,131.96 | 33,183.15 | 5.00% | 1,659.16 | 315.54 | 389.65 | 944.43 |
| 3 | 2029-11-08 | 8,754.00 | 2,449.86 | 626.39 | 11,830.25 | −30.00% | −3,549.07 | 357.46 | 0 | −3,867.47 |
| 4 | 2030-11-08 | 0 | 0 | 0 | 0 | 0% | 0 | 0 | 0 | 0 |
| 5 | 2031-11-08 | 0 | 0 | 0 | 0 | 0% | 0 | 0 | 0 | 0 |
| 6 | 2032-11-08 | 0 | 0 | 0 | 0 | 0% | 0 | 0 | 0 | 0 |
| 7 | 2033-11-08 | 0 | 0 | 0 | 0 | 0% | 0 | 0 | 0 | 0 |
| 8 | 2034-11-08 | 0 | 0 | 0 | 0 | 0% | 0 | 0 | 0 | 0 |
| 9 | 2035-11-08 | 0 | 0 | 0 | 0 | 0% | 0 | 0 | 0 | 0 |
| 10 | 2036-11-08 | 0 | 0 | 0 | 0 | 0% | 0 | 0 | 0 | 0 |

### Owner cash and operating balance sheet

Post-default balances are shown only as the frozen pre-recovery accounting amounts; common receives no recovery from them.

| P | SBC | D&A | Capex | WC inv. | Other reinv. | Net borrow | Owner cash | OCF margin | Debt | Owner IC | Total IC |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 1,993.49 | 1,275.83 | 1,196.09 | 96.55 | 2,392.19 | 465.49 | 3,467.27 | 8.70% | 9,015.49 | 37,641.51 | 46,657.00 |
| 2 | 1,659.16 | 1,061.86 | 663.66 | −1,337.32 | 1,327.33 | −78.87 | 1,273.74 | 3.84% | 8,936.61 | 37,312.19 | 46,248.80 |
| 3 | 0 | 354.91 | 59.15 | 0 | 0 | 0 | −3,571.72 | −30.19% | 8,936.61 | 37,016.43 | 45,953.05 |
| 4 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0% | 8,936.61 | 37,016.43 | 45,953.05 |
| 5 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0% | 8,936.61 | 37,016.43 | 45,953.05 |
| 6 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0% | 8,936.61 | 37,016.43 | 45,953.05 |
| 7 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0% | 8,936.61 | 37,016.43 | 45,953.05 |
| 8 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0% | 8,936.61 | 37,016.43 | 45,953.05 |
| 9 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0% | 8,936.61 | 37,016.43 | 45,953.05 |
| 10 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0% | 8,936.61 | 37,016.43 | 45,953.05 |

### Partition tests

| P | D | I | Recurring growth | E | CC | OCF margin | C | Paid AI | R | A |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 0 | 0 | 1.95% | 0 | 1 | 8.70% | 0 | 1% | 0 | 0 |
| 2 | 0 | 1 | −16.42% | 0 | 1 | 3.84% | 0 | 1% | 0 | 0 |
| 3 | **1** | 1 | −62.72% | 1 | 1 | −30.19% | 0 | 0% | 0 | 0 |
| 4 | 1 | 0 | −100% | 0 | 0 | 0% | 0 | 0% | 0 | 0 |
| 5 | 1 | 0 | −100% | 0 | 0 | 0% | 0 | 0% | 0 | 0 |
| 6 | 1 | 0 | −100% | 0 | 0 | 0% | 0 | 0% | 0 | 0 |
| 7 | 1 | 0 | −100% | 0 | 0 | 0% | 0 | 0% | 0 | 0 |
| 8 | 1 | 0 | −100% | 0 | 0 | 0% | 0 | 0% | 0 | 0 |
| 9 | 1 | 0 | −100% | 0 | 0 | 0% | 0 | 0% | 0 | 0 |
| 10 | 1 | 0 | −100% | 0 | 0 | 0% | 0 | 0% | 0 | 0 |

### Distress valuation

| Item | Amount |
|---|---:|
| PV of P1–P3 owner cash | 1,496.66 |
| Common recovery | 0 |
| Excess assets added | 0 |
| Unfloored equity value | 1,496.66 |
| Floored equity value | 1,496.66 |
| **Per ADS** | **1.29** |
| Net borrowing set to zero | **1.00** |
| `r − 100 bp` | 1.27 |
| `r + 100 bp` | 1.32 |

The equity floor does not bind. The unusual lower value at `r − 100 bp` arises because the lower rate increases the present weight of P3’s negative owner cash more than it increases the earlier positive receipts.

## Reproducibility

All model calculations, decimal-arithmetic checks, annual statements, balance-sheet rolls, partition tests, terminal returns and sensitivities are in [03-model-dcf.ps1](C:/Users/Dylan/projects/company-reports/SAP/SAP-20261109T234030Z-8fc9/workings/03-model-dcf.ps1), SHA-256:

`C449D321F689028F6405B1AC22E93C8FC7A12119721E5386C632AAE232FFEA16`

The script’s probability check sums to exactly **1.00** and reports **€145.35 per ADS**.

## Change log

| Finding | ID | Probability before → after | Value before → after |
|---|---|---:|---:|
| M1 initial representative-path DCF | O1 | 24% → 24% | Not modeled → **€209.16** |
| M2 initial representative-path DCF | O2 | 47% → 47% | Not modeled → **€155.14** |
| M3 initial representative-path DCF | O3 | 17% → 17% | Not modeled → **€95.31** |
| M4 initial representative-path DCF | O4 | 11% → 11% | Not modeled → **€54.72** |
| M5 initial distress valuation | O5 | 1% → 1% | Not modeled → **€1.29** |

## Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | AI Data Flywheel | 24% | **€209.16** |
| O2 | Suite Migration Harvest | 47% | **€155.14** |
| O3 | Costly Cloud Conversion | 17% | **€95.31** |
| O4 | Agent Interface Erosion | 11% | **€54.72** |
| O5 | Terminal Distress | 1% | **€1.29** |
|  | **Probability-weighted scenario value** | **100%** | **€145.35** |