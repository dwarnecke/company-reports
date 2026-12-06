**Constants —** \(r=0.0515\) Treasury 10-year nominal par yield, observed November 13, 2026 ([U.S. Treasury, Daily Treasury Par Yield Curve Rates, 11/13/2026 row](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value=2026&type=daily_treasury_yield_curve)) \(+\ 0.0441\) implied U.S. ERP, November 1, 2026 ([Aswath Damodaran, “Equity Risk Premiums,” trailing-12-month adjusted payout](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm)) \(=\mathbf{0.0956}\), or **9.56%**; valuation date **November 15, 2026 CST**; **151 million pre-split diluted shares**; excess assets **$4,398 million** = $2,109 million unencumbered liquidity + $2,289 million Nanya stake; \(L=\$0\) funded debt / $13,736 million opening operating invested capital \(=\mathbf{0\%}\); schedules are **USD millions except per-share amounts and percentages**.

# Sandisk Corporation (SNDK) — Model

## Result

The probability-weighted scenario value is **$1,201.69 per pre-split diluted share**. No market quote, consensus estimate, price target or reverse DCF entered the model.

No outcome or probability from the weigh stage changed. The model does, however, fade the time-boxed NBM and Flash Ventures economics after period 8 because the joint ventures currently co-terminate on December 31, 2034 and research found no demonstrated structural moat beyond period 10. This is a modeling refinement, not a new outcome.

| ID | Value/share | Value with net borrowing zero | \(r-100\) bp | \(r+100\) bp | Period-8 ratios held in terminal |
|---|---:|---:|---:|---:|---:|
| O1 HBF Platform | **$2,107.16** | $2,107.16 | $2,351.46 | $1,914.72 | $2,957.36 |
| O2 Contracted Reset | **$1,778.78** | $1,778.78 | $1,970.19 | $1,627.27 | $2,353.70 |
| O3 Capacity Rebalance | **$693.27** | $693.27 | $762.81 | $638.48 | $755.07 |
| O4 Contract Unwind | **$202.18** | $202.18 | $228.64 | $181.70 | $256.10 |
| O5 Execution Fracture | **$331.98** | $331.98 | $376.21 | $297.71 | $402.00 |

All calculations use decimal arithmetic and repeated decimal discount-factor multiplication. The known-value tests—\(100/4=25\), \(1.1^3=1.331\), and \(0.0515+0.0441=0.0956\)—passed. The reproducible calculation is [03-model-dcf.ps1](C:/Users/Dylan/projects/company-reports/SNDK/SNDK-20261115T074405Z-3539/workings/03-model-dcf.ps1).

Sources were retrieved November 15, 2026 at approximately 02:28 CST. “Fact” means a company, regulator or government disclosure; “derived” means arithmetic reproduced from stated inputs; “judgment” means a model assumption.

## Starting evidence and model construction

### Baseline and history

The filed TTM baseline is FY2026 plus Q1 FY2027 less Q1 FY2026. The normalized NI check removes the entire $1.321 billion TTM Nanya mark-to-market gain; income on cash and the Nanya holding is otherwise excluded because both assets are added separately. [Sandisk FY2026 Form 10-K, statements pp. 59–61](https://www.sec.gov/Archives/edgar/data/2023554/000162828026057406/sndk-20260703.htm); [Sandisk Q1 FY2027 Form 10-Q, statements pp. 5–8](https://www.sec.gov/Archives/edgar/data/2023554/000162828026068601/sndk-20261002.htm).

| Baseline line | TTM |
|---|---:|
| Revenue | 28,971 |
| Reported net income | 19,422 |
| Less: Nanya gain | (1,321) |
| Normalized net income check | **18,101** |
| D&A | 156 |
| PP&E capex | 181 |
| Working-capital investment | 1,809 |
| Other identified manufacturing reinvestment | 433 |
| Normalized NI / opening invested capital | **131.78%** |

The 131.78% return check reflects extraordinary current pricing and is not a terminal assumption. The full filed NAND cycle is:

| Fiscal year | Revenue | Gross margin | Operating margin | Net margin | D&A/revenue | Capex/revenue | WC investment/revenue | SBC/revenue |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
| FY2026 | 20,248 | 71.47% | 61.19% | 56.46% | 0.74% | 0.87% | 1.05% | 1.15% |
| FY2025 | 7,355 | 30.07% | (18.72%) | (22.31%) | 2.22% | 2.77% | 5.17% | 2.47% |
| FY2024 | 6,663 | 16.09% | (7.02%) | (10.09%) | 3.36% | 2.49% | 1.29% | 2.24% |
| FY2023 | 6,086 | 7.07% | (33.44%) | (35.21%) | 7.36% | 3.60% | (3.24%) | 2.71% |
| FY2022 | 9,754 | 33.26% | 12.30% | 10.91% | 5.38% | 4.20% | 6.15% | 1.75% |

FY2022–FY2024 include WDC allocations that may not equal standalone costs. [Sandisk amended Form 10, pp. 107–126](https://investor.sandisk.com/static-files/cdabab29-e7cf-452d-9912-a728215b0732); [FY2025 Form 10-K, pp. 61–63](https://www.sec.gov/Archives/edgar/data/2023554/000202355425000034/sndk-20250627.htm).

### Assumption register

| ID | Definition and value | Outcomes | Evidence and uncertainty |
|---|---|---|---|
| A1 | Common equity hurdle \(r=9.56\%\) | All | Newest required Treasury and Damodaran observations. No beta, debt spread or company premium added. |
| A2 | Terminal nominal growth \(g=2.00\%\) | All | Judgment: 2% inflation and zero mature real growth because no structural moat was established. The FOMC reaffirmed a 2% longer-run PCE inflation objective. [FOMC longer-run goals, reaffirmed January 27, 2026](https://www.federalreserve.gov/monetarypolicy/files/FOMC_LongerRunGoals.pdf). |
| A3 | Periods end November 15, 2027 through November 15, 2036 | All | Each receipt occurs at period end. Discount factors are built by repeated multiplication by 1.0956. |
| A4 | Period 1 includes 47/91 of guided Q2, FY27 Q3–Q4, FY28 Q1 and 44/91 of FY28 Q2 | All | Judgment: revenue is recognized evenly within each stub because no intra-quarter results exist. |
| A5 | Q1 annualized segment starts: Datacenter $19,208; Edge $23,328; Consumer $1,588 | All | Four times Q1 revenue by end market. [Q1 Form 10-Q, MD&A p. 35](https://www.sec.gov/Archives/edgar/data/2023554/000162828026068601/sndk-20261002.htm). Period-1 driver totals are calibrated by −3.98% to +7.11% to the quarterly component build. |
| A6 | Q2 midpoint: $12,400 revenue, 84.9% GAAP gross margin and $711 GAAP opex, implying 79.17% operating margin | All | Derived from company guidance. [Q1 FY2027 presentation, p. 15](https://investor.sandisk.com/static-files/4ca97b6e-7da4-4d52-b4ac-0e80f462716f). |
| A7 | Management FY2028–FY2030 reference: mid-to-high-teens revenue growth, about 80% non-GAAP GM, 75% non-GAAP operating margin and 50% adjusted FCF margin | O1–O3 reference | Management projection, not contractual fact. [Sandisk 2026 Investor Day release, “Sandisk Unveils New, Sustainable Financial Model”](https://investor.sandisk.com/news-releases/news-release-details/sandisk-details-growth-strategy-and-long-term-financial-model). |
| A8 | Tax starts at 14.3% in O1/O2, then fades to 21%; outcome-specific rates apply in O3–O5 | All | Q2 non-GAAP guidance is 14.3%. Malaysian holidays expire during 2028–2031; jurisdictional mix and loss utilization remain uncertain. [Q1 Form 10-Q, Note 14 pp. 28–29](https://www.sec.gov/Archives/edgar/data/2023554/000162828026068601/sndk-20261002.htm). |
| A9 | SBC is included in operating expense and is never added back | All | Forecast SBC ratios are shown in the annual driver tables. Q1 GAAP SBC was $91 million. |
| A10 | “Other reinvestment” includes FV notes/equity funding, manufacturing-enablement payments and owner-funded capacity investment outside PP&E | All | Known FV commitments are $7.141 billion, including $2.481 billion in the remaining FY2027 period. Actual Sandisk allocation of the announced Japan investment is undisclosed, making this a major uncertainty. [Q1 Form 10-Q, MD&A p. 39](https://www.sec.gov/Archives/edgar/data/2023554/000162828026068601/sndk-20261002.htm). |
| A11 | Q1 JV gross capex funding: external $44/$324 = 13.58%; wafer-purchase depreciation $132/$324 = 40.74%; Sandisk cash $148/$324 = 45.68% | All | Derived from [Q1 presentation, p. 14](https://investor.sandisk.com/static-files/4ca97b6e-7da4-4d52-b4ac-0e80f462716f). Only Sandisk cash funding enters owner reinvestment; external and depreciation funding are already netted and are not debt. |
| A12 | Opening IC = equity $18,134 + debt $0 − excess assets $4,398 = $13,736 | All | Latest balance sheet. [Q1 Form 10-Q, p. 5](https://www.sec.gov/Archives/edgar/data/2023554/000162828026068601/sndk-20261002.htm). |
| A13 | Opening operating NWC = AR 6,585 + inventory 3,016 + other current assets 574 − AP 736 − related AP 549 − accrued expenses 329 − accrued compensation 447 − contract liabilities 1,529 = 6,585 | All | Derived from the October 2 balance sheet. Refundable NBM deposits are instead netted against cash in excess assets. Tax balances are excluded from operating NWC. |
| A14 | Opening net PP&E $705; residual other operating capital $6,446 | All | Other capital includes core operating cash, goodwill, FV investments and other operating balances. Each period rolls by other reinvestment; PP&E rolls by capex less D&A; NWC rolls by WC investment. |
| A15 | \(L=0/13,736=0\%\); net borrowing and interest are zero | All | Funded debt was zero. The $1.5 billion revolver was undrawn and subject to a maximum-leverage covenant. Availability does not establish a sustainable lender-funded share in O4/O5, so the rule’s current \(L\) is retained. [Q1 Form 10-Q, Note 8 pp. 18–19](https://www.sec.gov/Archives/edgar/data/2023554/000162828026068601/sndk-20261002.htm). |
| A16 | Negative owner cash is funded by owners at \(r\), without new shares | O4 | The negative flows remain in the DCF. No acquisition, dividend or buyback flow is separately modeled; shares stay at 151 million. |
| A17 | Excess assets $4,398 are added at reported amount; related income is removed | All | Nanya is locked approximately through April 2029 and carries equity-price and tax risk. The policy nevertheless requires research’s excess assets to enter at their amount. |
| A18 | Periods 9–10 fade NBM/JV rents; terminal ratios are period-10 ratios | All | Flash Ventures currently co-terminate December 31, 2034. [Q1 Form 10-Q, Note 10 pp. 20–22](https://www.sec.gov/Archives/edgar/data/2023554/000162828026068601/sndk-20261002.htm). The period-8-ratio sensitivity shows the effect of omitting this fade. |
| A19 | October 2 balance sheet is used as the valuation-date proxy | All | No filed cash statement covers October 3–November 15. The 44 elapsed Q2 days are excluded from forecast receipts, but their unknown net cash change is assumed zero. This can change equity value dollar-for-dollar once disclosed. |

### Period-1 component build

Twenty percent of the $88.9 billion NBM RPO, or **$17.780 billion**, is expected to become revenue in the next twelve months, but it is only part of company revenue and does not establish margins. [Q1 Form 10-Q, Note 4 pp. 13–14](https://www.sec.gov/Archives/edgar/data/2023554/000162828026068601/sndk-20261002.htm).

| Outcome | Q2 future stub | FY27 Q3 | FY27 Q4 | FY28 Q1 | FY28 Q2 stub | Period-1 revenue |
|---|---:|---:|---:|---:|---:|---:|
| O1 | 6,404.4 | 11,780.0 | 12,369.0 | 13,235.0 | 6,720.9 | **50,509.3** |
| O2 | 6,404.4 | 11,780.0 | 12,369.0 | 13,150.0 | 6,624.2 | **50,327.6** |
| O3 | 6,404.4 | 11,160.0 | 10,826.0 | 10,718.0 | 5,173.6 | **44,282.0** |
| O4 | 6,404.4 | 8,000.0 | 6,500.0 | 6,000.0 | 2,707.7 | **29,612.1** |
| O5 | 6,404.4 | 10,000.0 | 8,500.0 | 7,500.0 | 3,626.4 | **36,030.8** |

### Period-1 comparison tables

“Margin” means GAAP operating margin. Capex means policy PP&E capex; the latest-quarter total cash-capex run rate including JV funding would be $808 million rather than $216 million.

#### O1 HBF Platform

| Line | Outcome | Guidance | Latest-quarter annualized run rate | Target or signed contract |
|---|---:|---:|---:|---|
| Revenue | 50,509.3 | Q2 midpoint ×4 = 49,600 | 44,124 | FY28–30 +15%–19%; NTM RPO 17,780 |
| Operating margin | 76.50% | 79.17% derived | 79.59% | 75% non-GAAP FY28–30 |
| PP&E capex | 303.1 | Not guided | 216.0 | FY27 investment expected to rise; no dollar target |
| D&A | 404.1 | Not guided | 172.0 | None |
| Tax rate | 14.30% | 14.30% non-GAAP | 13.07% | None |

#### O2 Contracted Reset

| Line | Outcome | Guidance | Latest-quarter annualized run rate | Target or signed contract |
|---|---:|---:|---:|---|
| Revenue | 50,327.6 | 49,600 | 44,124 | FY28–30 +15%–19%; NTM RPO 17,780 |
| Operating margin | 75.70% | 79.17% | 79.59% | 75% non-GAAP |
| PP&E capex | 302.0 | Not guided | 216.0 | Increased FY27 investment; no dollar target |
| D&A | 402.6 | Not guided | 172.0 | None |
| Tax rate | 14.30% | 14.30% | 13.07% | None |

#### O3 Capacity Rebalance

| Line | Outcome | Guidance | Latest-quarter annualized run rate | Target or signed contract |
|---|---:|---:|---:|---|
| Revenue | 44,282.0 | 49,600 | 44,124 | Management target not achieved in this mechanism |
| Operating margin | 55.00% | 79.17% | 79.59% | 75% target displaced by price/cost compression |
| PP&E capex | 310.0 | Not guided | 216.0 | Continued node and capacity investment |
| D&A | 442.8 | Not guided | 172.0 | None |
| Tax rate | 15.00% | 14.30% | 13.07% | Holiday expiry begins during forecast |

#### O4 Contract Unwind

| Line | Outcome | Guidance | Latest-quarter annualized run rate | Target or signed contract |
|---|---:|---:|---:|---|
| Revenue | 29,612.1 | 49,600 | 44,124 | Guidance is superseded after the modeled breach |
| Operating margin | 9.00% | 79.17% | 79.59% | Contract recovery is only partial |
| PP&E capex | 444.2 | Not guided | 216.0 | Fixed infrastructure despite lower revenue |
| D&A | 444.2 | Not guided | 172.0 | Fixed-cost/depreciation intensity rises |
| Tax rate | 10.00% | 14.30% | 13.07% | Judgment: adverse jurisdiction mix and limited benefit recognition |

#### O5 Execution Fracture

| Line | Outcome | Guidance | Latest-quarter annualized run rate | Target or signed contract |
|---|---:|---:|---:|---|
| Revenue | 36,030.8 | 49,600 | 44,124 | Guidance is superseded by execution failure |
| Operating margin | 15.00% | 79.17% | 79.59% | Qualification, yield and fixed-cost damage |
| PP&E capex | 720.6 | Not guided | 216.0 | Repair, qualification and node-transition spending |
| D&A | 540.5 | Not guided | 172.0 | Fixed-cost/depreciation intensity rises |
| Tax rate | 15.00% | 14.30% | 13.07% | Judgment near guided rate |

O1/O2 revenue is 14.47%/14.06% above the Q1 run rate because Q2 guidance itself annualizes to 12.41% above Q1, followed by modest FY28 growth in the final stub. Neither forecast is more than 2% above the guidance scale check.

O3–O5 deliberately differ from guidance and management targets because the defining outcome mechanisms occur after the remaining guided Q2 stub. Capex and D&A differ by more than 10% from the latest run rate because Q1 PP&E capex and D&A were only 0.49% and 0.39% of revenue, below the five-year 0.74%–7.36% D&A and 0.87%–4.20% capex ranges. O4/O5 tax deviations are judgments about loss utilization and jurisdictional mix; exact cash-tax consequences cannot be established.

## O1 — HBF Platform, 10%

HBF contributes no period-1 revenue. Datacenter volume and price accelerate in periods 3–4 only after the outcome’s assumed qualification and ramp. Sandisk has taped out a die and targets samples in 2027, but no order, production qualification or commercial economics are disclosed; the specification is open and therefore provides no exclusive standard. [Sandisk HBF presentation, pp. 6, 13 and 19](https://investor.sandisk.com/static-files/cf296cec-371c-4773-9280-7e591e9cf026).

The period-2 owner-cash bridge is **65.45% NI + 1.00% D&A − 1.50% capex − 3.00% WC − 13.50% other reinvestment + 0% borrowing = 48.45%**.

“V/P” is volume/price growth. “Ratios” are GM/opex/tax/SBC. “Reinvestment” is D&A/capex/WC/other, all as percentages of revenue.

| T / end date | DC V/P; revenue | Edge V/P; revenue | Consumer V/P; revenue | Total; growth | Ratios | Reinvestment |
|---|---|---|---|---:|---|---|
| 1 / 2027-11-15 | 12%/0%; 22,020.3 | 17%/(3%); 27,099.3 | (5%)/(10%); 1,389.8 | 50,509.3; 14.47% | 82.5/6/14.3/1.3 | 0.8/0.6/5/11 |
| 2 / 2028-11-15 | 20%/0%; 26,424.3 | 15%/1%; 31,475.8 | 5%/0%; 1,459.2 | 59,359.3; 17.52% | 82/5/15/1.3 | 1/1.5/3/13.5 |
| 3 / 2029-11-15 | 25%/3%; 34,021.3 | 15%/1%; 36,559.1 | 3%/(1%); 1,488.0 | 72,068.4; 21.41% | 81/5/16/1.2 | 1/1.5/3/13.5 |
| 4 / 2030-11-15 | 25%/5%; 44,653.0 | 12%/1%; 41,355.7 | 2%/(1%); 1,502.6 | 87,511.2; 21.43% | 80/5/17/1.2 | 1/1.5/3/13.5 |
| 5 / 2031-11-15 | 15%/2%; 52,377.9 | 8%/0%; 44,664.1 | 2%/(1%); 1,517.3 | 98,559.4; 12.62% | 76/5.5/18/1.2 | 1.2/1.8/2.5/12 |
| 6 / 2032-11-15 | 10%/0%; 57,615.7 | 6%/(1%); 46,870.5 | 2%/(1%); 1,532.2 | 106,018.4; 7.57% | 70/6/19/1.2 | 1.5/2/2/10 |
| 7 / 2033-11-15 | 8%/(1%); 61,602.7 | 5%/(1%); 48,721.9 | 2%/(1%); 1,547.2 | 111,871.8; 5.52% | 63/6.5/20/1.3 | 1.8/2.2/1.5/8 |
| 8 / 2034-11-15 | 6%/(1%); 64,645.9 | 4%/(1%); 50,164.1 | 2%/(1%); 1,562.3 | 116,372.3; 4.02% | 60/7/21/1.4 | 2/2.5/1.2/5 |
| 9 / 2035-11-15 | 4%/(1%); 66,559.4 | 3%/(1%); 51,152.3 | 2%/(1%); 1,577.7 | 119,289.4; 2.51% | 42/7.5/21/1.5 | 2.2/2.8/0.8/5 |
| 10 / 2036-11-15 | 3.5%/(1%); 68,200.1 | 3%/(1%); 52,160.0 | 2%/(1%); 1,593.1 | 121,953.3; 2.23% | 35/8/21/1.5 | 2.3/3/0.6/4.5 |

Interest, other asset income and net borrowing are zero.

| T | Revenue | Gross profit | Opex incl. SBC | Operating income / pretax | Tax | Net income | SBC memo | D&A | Capex | WC investment | Other reinvestment | Owner cash / margin | DF | PV owner cash |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---|---:|---:|
| 1 | 50,509.3 | 41,670.2 | 3,030.6 | 38,639.6 | 5,525.5 | 33,114.1 | 656.6 | 404.1 | 303.1 | 2,525.5 | 5,556.0 | 25,133.7 / 49.76% | 1.095600 | 22,940.6 |
| 2 | 59,359.3 | 48,674.7 | 2,968.0 | 45,706.7 | 6,856.0 | 38,850.7 | 771.7 | 593.6 | 890.4 | 1,780.8 | 8,013.5 | 28,759.6 / 48.45% | 1.200339 | 23,959.6 |
| 3 | 72,068.4 | 58,375.4 | 3,603.4 | 54,772.0 | 8,763.5 | 46,008.5 | 864.8 | 720.7 | 1,081.0 | 2,162.1 | 9,729.2 | 33,756.8 / 46.84% | 1.315092 | 25,668.8 |
| 4 | 87,511.2 | 70,009.0 | 4,375.6 | 65,633.4 | 11,157.7 | 54,475.7 | 1,050.1 | 875.1 | 1,312.7 | 2,625.3 | 11,814.0 | 39,598.8 / 45.25% | 1.440815 | 27,483.6 |
| 5 | 98,559.4 | 74,905.1 | 5,420.8 | 69,484.3 | 12,507.2 | 56,977.2 | 1,182.7 | 1,182.7 | 1,774.1 | 2,464.0 | 11,827.1 | 42,094.7 / 42.71% | 1.578556 | 26,666.6 |
| 6 | 106,018.4 | 74,212.9 | 6,361.1 | 67,851.8 | 12,891.8 | 54,960.0 | 1,272.2 | 1,590.3 | 2,120.4 | 2,120.4 | 10,601.8 | 41,707.7 / 39.34% | 1.729466 | 24,115.9 |
| 7 | 111,871.8 | 70,479.3 | 7,271.7 | 63,207.6 | 12,641.5 | 50,566.1 | 1,454.3 | 2,013.7 | 2,461.2 | 1,678.1 | 8,949.7 | 39,490.8 / 35.30% | 1.894803 | 20,841.6 |
| 8 | 116,372.3 | 69,823.4 | 8,146.1 | 61,677.3 | 12,952.2 | 48,725.1 | 1,629.2 | 2,327.4 | 2,909.3 | 1,396.5 | 5,818.6 | 40,928.2 / 35.17% | 2.075947 | 19,715.4 |
| 9 | 119,289.4 | 50,101.6 | 8,946.7 | 41,154.8 | 8,642.5 | 32,512.3 | 1,789.3 | 2,624.4 | 3,340.1 | 954.3 | 5,964.5 | 24,877.8 / 20.86% | 2.274407 | 10,938.1 |
| 10 | 121,953.3 | 42,683.6 | 9,756.3 | 32,927.4 | 6,914.7 | 26,012.6 | 1,829.3 | 2,804.9 | 3,658.6 | 731.7 | 5,487.9 | 18,939.3 / 15.53% | 2.491840 | 7,600.5 |

| T | Operating NWC | Net PP&E | Other operating capital | Invested capital | Debt |
|---|---:|---:|---:|---:|---:|
| 1 | 9,110.5 | 604.0 | 12,002.0 | 21,716.5 | 0 |
| 2 | 10,891.2 | 900.8 | 20,015.5 | 31,807.6 | 0 |
| 3 | 13,053.3 | 1,261.1 | 29,744.8 | 44,059.2 | 0 |
| 4 | 15,678.6 | 1,698.7 | 41,558.8 | 58,936.1 | 0 |
| 5 | 18,142.6 | 2,290.0 | 53,385.9 | 73,818.6 | 0 |
| 6 | 20,263.0 | 2,820.1 | 63,987.7 | 87,070.9 | 0 |
| 7 | 21,941.1 | 3,267.6 | 72,937.5 | 98,146.2 | 0 |
| 8 | 23,337.5 | 3,849.5 | 78,756.1 | 105,943.1 | 0 |
| 9 | 24,291.8 | 4,565.2 | 84,720.6 | 113,577.6 | 0 |
| 10 | 25,023.6 | 5,418.9 | 90,208.5 | 120,650.9 | 0 |

| Terminal/value item | O1 |
|---|---:|
| Terminal revenue / GM / operating margin | 124,392.3 / 35.00% / 27.00% |
| Terminal NI / D&A / capex | 26,532.9 / 2,861.0 / 3,731.8 |
| Terminal NWC / WC investment | 25,524.0 / 500.5 |
| Other reinvestment / total net investment | 5,597.7 / 6,968.9 |
| Terminal owner cash | **19,564.0** |
| Reinvestment rate / implied RONC / BS incremental RONC | 26.27% / **7.61%** / **7.47%** |
| Terminal IC / whole-capital ROIC | 127,619.8 / 21.37% |
| PV explicit / terminal value at T10 / PV terminal | 209,930.8 / 258,783.2 / 103,852.2 |
| Excess assets / unfloored equity | 4,398.0 / 318,181.0 |
| Per-share value / zero-borrowing value | **$2,107.16 / $2,107.16** |

## O2 — Contracted Reset, 40%

Eight NBMs cover about half of FY2027 bits and two-thirds of FY2028 bits; the weighted duration exceeds four years, and minimum contracted revenue at floor pricing is $93.9 billion. Exact pricing formulas, allocation and guarantee draw conditions remain undisclosed. [Q1 presentation, p. 10](https://investor.sandisk.com/static-files/4ca97b6e-7da4-4d52-b4ac-0e80f462716f); [Q1 Form 10-Q, Note 4](https://www.sec.gov/Archives/edgar/data/2023554/000162828026068601/sndk-20261002.htm).

The period-2 owner-cash bridge is **62.05% NI + 1.00% D&A − 1.00% capex − 3.00% WC − 11.50% other reinvestment = 47.55%**.

| T / end date | DC V/P; revenue | Edge V/P; revenue | Consumer V/P; revenue | Total; growth | GM/opex/tax/SBC | D&A/capex/WC/other |
|---|---|---|---|---:|---|---|
| 1 / 2027-11-15 | 10%/0%; 21,819.2 | 16%/(3%); 27,106.3 | (5%)/(10%); 1,402.1 | 50,327.6; 14.06% | 82/6.3/14.3/1.3 | 0.8/0.6/5/10 |
| 2 / 2028-11-15 | 20%/0%; 26,183.0 | 15%/0%; 31,172.3 | 5%/0%; 1,472.2 | 58,827.5; 16.89% | 79/6/15/1.3 | 1/1/3/11.5 |
| 3 / 2029-11-15 | 18%/0%; 30,895.9 | 15%/0%; 35,848.1 | 3%/0%; 1,516.4 | 68,260.4; 16.03% | 79/6/16/1.2 | 1/1/3/11.5 |
| 4 / 2030-11-15 | 18%/0%; 36,457.2 | 15%/0%; 41,225.3 | 3%/0%; 1,561.9 | 79,244.4; 16.09% | 79/6/17/1.2 | 1/1/3/11.5 |
| 5 / 2031-11-15 | 10%/(1%); 39,701.9 | 8%/(1%); 44,078.1 | 2%/(1%); 1,577.2 | 85,357.2; 7.71% | 74/6/18/1.2 | 1.2/1.5/2.5/10 |
| 6 / 2032-11-15 | 8%/(1%); 42,449.3 | 6%/(1%); 46,255.6 | 2%/(1%); 1,592.6 | 90,297.4; 5.79% | 68/6.5/19/1.2 | 1.5/2/2/8 |
| 7 / 2033-11-15 | 6%/(1%); 44,546.3 | 5%/(1%); 48,082.7 | 2%/(1%); 1,608.2 | 94,237.1; 4.36% | 60/7/20/1.3 | 1.8/2.4/1.5/7 |
| 8 / 2034-11-15 | 5%/(1%); 46,305.8 | 4%/(1%); 49,505.9 | 2%/(1%); 1,624.0 | 97,435.7; 3.39% | 55/7.5/21/1.4 | 2/2.7/1.2/5.5 |
| 9 / 2035-11-15 | 4%/(1%); 47,676.5 | 3%/(1%); 50,481.2 | 2%/(1%); 1,639.9 | 99,797.6; 2.42% | 40/8/21/1.5 | 2.2/3/0.8/4.5 |
| 10 / 2036-11-15 | 3.5%/(1%); 48,851.7 | 3%/(1%); 51,475.6 | 2%/(1%); 1,656.0 | 101,983.3; 2.19% | 33/8/21/1.5 | 2.3/3.2/0.6/4 |

| T | Revenue | Gross profit | Opex | Operating income / pretax | Tax | Net income | SBC | D&A | Capex | WC | Other | Owner cash / margin | DF | PV |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---|---:|---:|
| 1 | 50,327.6 | 41,268.6 | 3,170.6 | 38,098.0 | 5,448.0 | 32,650.0 | 654.3 | 402.6 | 302.0 | 2,516.4 | 5,032.8 | 25,201.5 / 50.07% | 1.095600 | 23,002.4 |
| 2 | 58,827.5 | 46,473.7 | 3,529.6 | 42,944.0 | 6,441.6 | 36,502.4 | 764.8 | 588.3 | 588.3 | 1,764.8 | 6,765.2 | 27,972.5 / 47.55% | 1.200339 | 23,303.8 |
| 3 | 68,260.4 | 53,925.7 | 4,095.6 | 49,830.1 | 7,972.8 | 41,857.3 | 819.1 | 682.6 | 682.6 | 2,047.8 | 7,849.9 | 31,959.5 / 46.82% | 1.315092 | 24,302.1 |
| 4 | 79,244.4 | 62,603.1 | 4,754.7 | 57,848.4 | 9,834.2 | 48,014.2 | 950.9 | 792.4 | 792.4 | 2,377.3 | 9,113.1 | 36,523.7 / 46.09% | 1.440815 | 25,349.4 |
| 5 | 85,357.2 | 63,164.3 | 5,121.4 | 58,042.9 | 10,447.7 | 47,595.2 | 1,024.3 | 1,024.3 | 1,280.4 | 2,133.9 | 8,535.7 | 36,669.4 / 42.96% | 1.578556 | 23,229.7 |
| 6 | 90,297.4 | 61,402.3 | 5,869.3 | 55,532.9 | 10,551.3 | 44,981.7 | 1,083.6 | 1,354.5 | 1,805.9 | 1,805.9 | 7,223.8 | 35,500.4 / 39.32% | 1.729466 | 20,526.8 |
| 7 | 94,237.1 | 56,542.3 | 6,596.6 | 49,945.7 | 9,989.1 | 39,956.5 | 1,225.1 | 1,696.3 | 2,261.7 | 1,413.6 | 6,596.6 | 31,381.0 / 33.30% | 1.894803 | 16,561.6 |
| 8 | 97,435.7 | 53,589.6 | 7,307.7 | 46,282.0 | 9,719.2 | 36,562.8 | 1,364.1 | 1,948.7 | 2,630.8 | 1,169.2 | 5,359.0 | 29,352.5 / 30.13% | 2.075947 | 14,139.3 |
| 9 | 99,797.6 | 39,919.0 | 7,983.8 | 31,935.2 | 6,706.4 | 25,228.8 | 1,497.0 | 2,195.5 | 2,993.9 | 798.4 | 4,490.9 | 19,141.2 / 19.18% | 2.274407 | 8,415.9 |
| 10 | 101,983.3 | 33,654.5 | 8,158.7 | 25,495.8 | 5,354.1 | 20,141.7 | 1,529.7 | 2,345.6 | 3,263.5 | 611.9 | 4,079.3 | 14,532.6 / 14.25% | 2.491840 | 5,832.1 |

| T | NWC | Net PP&E | Other operating capital | Invested capital | Debt |
|---|---:|---:|---:|---:|---:|
| 1 | 9,101.4 | 604.3 | 11,478.8 | 21,184.5 | 0 |
| 2 | 10,866.2 | 604.3 | 18,243.9 | 29,714.5 | 0 |
| 3 | 12,914.0 | 604.3 | 26,093.9 | 39,612.2 | 0 |
| 4 | 15,291.3 | 604.3 | 35,207.0 | 51,102.7 | 0 |
| 5 | 17,425.3 | 860.4 | 43,742.7 | 62,028.4 | 0 |
| 6 | 19,231.2 | 1,311.9 | 50,966.5 | 71,509.6 | 0 |
| 7 | 20,644.8 | 1,877.3 | 57,563.1 | 80,085.2 | 0 |
| 8 | 21,814.0 | 2,559.4 | 62,922.0 | 87,295.4 | 0 |
| 9 | 22,612.4 | 3,357.8 | 67,412.9 | 93,383.1 | 0 |
| 10 | 23,224.3 | 4,275.6 | 71,492.3 | 98,992.2 | 0 |

| Terminal/value item | O2 |
|---|---:|
| Terminal revenue / GM / operating margin | 104,023.0 / 33.00% / 25.00% |
| NI / D&A / capex | 20,544.5 / 2,392.5 / 3,328.7 |
| NWC / WC investment / other reinvestment | 23,688.8 / 464.5 / 4,160.9 |
| Net investment / owner cash | 5,561.6 / **14,982.9** |
| Reinvestment rate / RONC / BS RONC | 27.07% / **7.39%** / **7.24%** |
| Terminal IC / whole-capital ROIC | 104,553.8 / 20.19% |
| PV explicit / TV10 / PV terminal | 184,663.2 / 198,186.9 / 79,534.3 |
| Excess assets / unfloored equity | 4,398.0 / 268,595.5 |
| Per-share / zero-borrowing value | **$1,778.78 / $1,778.78** |

## O3 — Capacity Rebalance, 35%

Volume continues to grow, but ASP/GB declines as node transitions and rival investment restore supply. Kioxia targets cost-per-GB reductions in the 10% range annually, while its disclosed investment and SK hynix’s new NAND cleanroom establish an actual supply-response mechanism. [Kioxia 2026 Investor Day script, pp. 16–18](https://www.kioxia-holdings.com/content/dam/kioxia-hd/en-jp/ir/library/event/asset/Kioxia_Investor_Day_2026_en_script.pdf); [SK hynix Q3 2026 results](https://news.skhynix.com/en/q3-2026-business-results/).

The period-2 owner-cash bridge is **40.00% NI + 1.50% D&A − 2.00% capex − 3.00% WC − 11.50% other reinvestment = 25.00%**.

| T / end date | DC V/P; revenue | Edge V/P; revenue | Consumer V/P; revenue | Total; growth | GM/opex/tax/SBC | D&A/capex/WC/other |
|---|---|---|---|---:|---|---|
| 1 / 2027-11-15 | 8%/(10%); 19,717.5 | 5%/(10%); 23,281.6 | (10%)/(15%); 1,283.0 | 44,282.0; 0.36% | 62/7/15/1.4 | 1/0.7/3/8 |
| 2 / 2028-11-15 | 12%/(4%); 21,200.2 | 10%/(4%); 24,585.3 | 5%/(5%); 1,279.8 | 47,065.3; 6.29% | 56.5/7/19.2/1.4 | 1.5/2/3/11.5 |
| 3 / 2029-11-15 | 15%/(5%); 23,161.3 | 12%/(5%); 26,158.8 | 5%/(5%); 1,276.6 | 50,596.6; 7.50% | 56.5/7/19.2/1.4 | 1.5/2/3/11.5 |
| 4 / 2030-11-15 | 15%/(5%); 25,303.7 | 12%/(5%); 27,833.0 | 5%/(5%); 1,273.4 | 54,410.0; 7.54% | 56.5/7/19.2/1.4 | 1.5/2/3/11.5 |
| 5 / 2031-11-15 | 10%/(6%); 26,164.0 | 8%/(6%); 28,256.0 | 3%/(5%); 1,246.0 | 55,666.0; 2.31% | 50/7.5/20/1.4 | 1.8/2.2/2/9 |
| 6 / 2032-11-15 | 8%/(5%); 26,844.3 | 6%/(5%); 28,453.8 | 3%/(4%); 1,232.0 | 56,530.1; 1.55% | 43/7.5/21/1.4 | 2/2.5/1.5/7 |
| 7 / 2033-11-15 | 6%/(4%); 27,316.7 | 5%/(4%); 28,681.5 | 2.5%/(3%); 1,225.0 | 57,223.1; 1.23% | 36/7.5/21/1.5 | 2.3/2.8/1/5.5 |
| 8 / 2034-11-15 | 5%/(3%); 27,822.1 | 4%/(3%); 28,933.8 | 2.5%/(2%); 1,230.5 | 57,986.4; 1.33% | 30/8/21/1.5 | 2.5/3/0.8/4 |
| 9 / 2035-11-15 | 4%/(2%); 28,356.3 | 3%/(2%); 29,205.8 | 2%/(1.5%); 1,236.2 | 58,798.3; 1.40% | 27/8/21/1.5 | 2.6/3.2/0.7/3.5 |
| 10 / 2036-11-15 | 3.5%/(1.5%); 28,908.5 | 3%/(1.5%); 29,630.8 | 2%/(1%); 1,248.4 | 59,787.6; 1.68% | 25/8/21/1.5 | 2.6/3.3/0.6/3 |

| T | Revenue | Gross profit | Opex | Operating income | Tax | Net income | SBC | D&A | Capex | WC | Other | Owner cash / margin | DF | PV |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---|---:|---:|
| 1 | 44,282.0 | 27,454.9 | 3,099.7 | 24,355.1 | 3,653.3 | 20,701.8 | 619.9 | 442.8 | 310.0 | 1,328.5 | 3,542.6 | 15,963.7 / 36.05% | 1.095600 | 14,570.7 |
| 2 | 47,065.3 | 26,591.9 | 3,294.6 | 23,297.3 | 4,473.1 | 18,824.3 | 658.9 | 706.0 | 941.3 | 1,412.0 | 5,412.5 | 11,764.5 / 25.00% | 1.200339 | 9,800.9 |
| 3 | 50,596.6 | 28,587.1 | 3,541.8 | 25,045.3 | 4,808.7 | 20,236.6 | 708.4 | 758.9 | 1,011.9 | 1,517.9 | 5,818.6 | 12,647.1 / 25.00% | 1.315092 | 9,616.9 |
| 4 | 54,410.0 | 30,741.7 | 3,808.7 | 26,933.0 | 5,171.1 | 21,761.8 | 761.7 | 816.2 | 1,088.2 | 1,632.3 | 6,257.2 | 13,600.3 / 25.00% | 1.440815 | 9,439.3 |
| 5 | 55,666.0 | 27,833.0 | 4,175.0 | 23,658.1 | 4,731.6 | 18,926.4 | 779.3 | 1,002.0 | 1,224.7 | 1,113.3 | 5,009.9 | 12,580.5 / 22.60% | 1.578556 | 7,969.6 |
| 6 | 56,530.1 | 24,308.0 | 4,239.8 | 20,068.2 | 4,214.3 | 15,853.9 | 791.4 | 1,130.6 | 1,413.3 | 848.0 | 3,957.1 | 10,766.2 / 19.05% | 1.729466 | 6,225.1 |
| 7 | 57,223.1 | 20,600.3 | 4,291.7 | 16,308.6 | 3,424.8 | 12,883.8 | 858.3 | 1,316.1 | 1,602.2 | 572.2 | 3,147.3 | 8,878.2 / 15.52% | 1.894803 | 4,685.5 |
| 8 | 57,986.4 | 17,395.9 | 4,638.9 | 12,757.0 | 2,679.0 | 10,078.0 | 869.8 | 1,449.7 | 1,739.6 | 463.9 | 2,319.5 | 7,004.8 / 12.08% | 2.075947 | 3,374.2 |
| 9 | 58,798.3 | 15,875.6 | 4,703.9 | 11,171.7 | 2,346.1 | 8,825.6 | 882.0 | 1,528.8 | 1,881.5 | 411.6 | 2,057.9 | 6,003.3 / 10.21% | 2.274407 | 2,639.5 |
| 10 | 59,787.6 | 14,946.9 | 4,783.0 | 10,163.9 | 2,134.4 | 8,029.5 | 896.8 | 1,554.5 | 1,973.0 | 358.7 | 1,793.6 | 5,458.6 / 9.13% | 2.491840 | 2,190.6 |

| T | NWC | Net PP&E | Other operating capital | Invested capital | Debt |
|---|---:|---:|---:|---:|---:|
| 1 | 7,913.5 | 572.2 | 9,988.6 | 18,474.2 | 0 |
| 2 | 9,325.4 | 807.5 | 15,401.1 | 25,534.0 | 0 |
| 3 | 10,843.3 | 1,060.5 | 21,219.7 | 33,123.5 | 0 |
| 4 | 12,475.6 | 1,332.5 | 27,476.8 | 41,285.0 | 0 |
| 5 | 13,588.9 | 1,555.2 | 32,486.8 | 47,630.9 | 0 |
| 6 | 14,436.9 | 1,837.8 | 36,443.9 | 52,718.6 | 0 |
| 7 | 15,009.1 | 2,123.9 | 39,591.2 | 56,724.2 | 0 |
| 8 | 15,473.0 | 2,413.9 | 41,910.6 | 59,797.5 | 0 |
| 9 | 15,884.6 | 2,766.7 | 43,968.6 | 62,619.8 | 0 |
| 10 | 16,243.3 | 3,185.2 | 45,762.2 | 65,190.7 | 0 |

| Terminal/value item | O3 |
|---|---:|
| Revenue / GM / operating margin | 60,983.4 / 25.00% / 17.00% |
| NI / D&A / capex | 8,190.1 / 1,585.6 / 2,012.5 |
| NWC / WC investment / other | 16,568.2 / 324.9 / 1,829.5 |
| Net investment / owner cash | 2,581.3 / **5,608.8** |
| Reinvestment rate / RONC / BS RONC | 31.52% / **6.35%** / **6.22%** |
| Terminal IC / ROIC | 67,771.9 / 12.32% |
| PV explicit / TV10 / PV terminal | 70,512.5 / 74,190.7 / 29,773.5 |
| Excess assets / unfloored equity | 4,398.0 / 104,684.0 |
| Per-share / zero-borrowing value | **$693.27 / $693.27** |

## O4 — Contract Unwind, 10%

The remaining guided Q2 stub is delivered before customer breach or renegotiation forces supply into a weaker market. The revenue trough is $25.371 billion in period 2, **42.50% below** the Q1 annualized run rate. The 10-K says financial guarantees may offset only part of lost revenue and affected volume may need to be remarketed at lower prices. [FY2026 Form 10-K, Risk Factors pp. 22–23](https://www.sec.gov/Archives/edgar/data/2023554/000162828026057406/sndk-20260703.htm).

The trough bridge is **(2.00%) NI + 2.00% D&A − 2.00% capex − (4.00%) WC investment − 4.50% other reinvestment = (2.50%)**. Negative owner cash in periods 2–3 is funded by owners.

| T / end date | DC V/P; revenue | Edge V/P; revenue | Consumer V/P; revenue | Total; growth | GM/opex/tax/SBC | D&A/capex/WC/other |
|---|---|---|---|---:|---|---|
| 1 / 2027-11-15 | (10%)/(20%); 13,279.1 | (15%)/(20%); 15,231.4 | (15%)/(15%); 1,101.6 | 29,612.1; (32.89%) | 18/9/10/1.5 | 1.5/1.5/(4)/4.5 |
| 2 / 2028-11-15 | (5%)/(10%); 11,353.6 | (5%)/(10%); 13,022.8 | (5%)/(5%); 994.2 | 25,370.7; (14.32%) | 5/7/0/1.5 | 2/2/(4)/4.5 |
| 3 / 2029-11-15 | 15%/5%; 13,709.5 | 15%/5%; 15,725.1 | 10%/2%; 1,115.5 | 30,550.1; 20.41% | 12/7/5/1.5 | 2/2/0/5 |
| 4 / 2030-11-15 | 15%/3%; 16,238.9 | 15%/3%; 18,626.3 | 10%/2%; 1,251.6 | 36,116.8; 18.22% | 20/7/10/1.5 | 2/2/0.5/5 |
| 5 / 2031-11-15 | 10%/0%; 17,862.8 | 10%/0%; 20,489.0 | 6%/0%; 1,326.7 | 39,678.5; 9.86% | 25/7/15/1.5 | 2.2/2.3/0.8/5 |
| 6 / 2032-11-15 | 8%/(1%); 19,098.9 | 8%/(1%); 21,906.8 | 5%/(1%); 1,379.1 | 42,384.8; 6.82% | 27/7/18/1.5 | 2.3/2.5/0.8/4.5 |
| 7 / 2033-11-15 | 6%/(1%); 20,042.3 | 6%/(1%); 22,989.0 | 4%/(1%); 1,419.9 | 44,451.3; 4.88% | 25/7.5/20/1.5 | 2.5/2.8/0.7/4 |
| 8 / 2034-11-15 | 5%/(1%); 20,834.0 | 5%/(1%); 23,897.1 | 3%/(1%); 1,447.9 | 46,179.0; 3.89% | 23/7.5/21/1.5 | 2.6/3/0.6/3.5 |
| 9 / 2035-11-15 | 4%/(1%); 21,450.7 | 4%/(1%); 24,604.4 | 2.5%/(1%); 1,469.3 | 47,524.4; 2.91% | 20/8/21/1.5 | 2.7/3.2/0.5/3 |
| 10 / 2036-11-15 | 3.5%/(1%); 21,979.5 | 3%/(1%); 25,089.1 | 2%/(1%); 1,483.7 | 48,552.3; 2.16% | 18/8/21/1.5 | 2.8/3.3/0.4/2.5 |

| T | Revenue | Gross profit | Opex | Operating income | Tax | Net income | SBC | D&A | Capex | WC | Other | Owner cash / margin | DF | PV |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---|---:|---:|
| 1 | 29,612.1 | 5,330.2 | 2,665.1 | 2,665.1 | 266.5 | 2,398.6 | 444.2 | 444.2 | 444.2 | (1,184.5) | 1,332.5 | 2,250.5 / 7.60% | 1.095600 | 2,054.1 |
| 2 | 25,370.7 | 1,268.5 | 1,775.9 | (507.4) | 0.0 | (507.4) | 380.6 | 507.4 | 507.4 | (1,014.8) | 1,141.7 | (634.3) / (2.50%) | 1.200339 | (528.4) |
| 3 | 30,550.1 | 3,666.0 | 2,138.5 | 1,527.5 | 76.4 | 1,451.1 | 458.3 | 611.0 | 611.0 | 0.0 | 1,527.5 | (76.4) / (0.25%) | 1.315092 | (58.1) |
| 4 | 36,116.8 | 7,223.4 | 2,528.2 | 4,695.2 | 469.5 | 4,225.7 | 541.8 | 722.3 | 722.3 | 180.6 | 1,805.8 | 2,239.2 / 6.20% | 1.440815 | 1,554.2 |
| 5 | 39,678.5 | 9,919.6 | 2,777.5 | 7,142.1 | 1,071.3 | 6,070.8 | 595.2 | 872.9 | 912.6 | 317.4 | 1,983.9 | 3,729.8 / 9.40% | 1.578556 | 2,362.8 |
| 6 | 42,384.8 | 11,443.9 | 2,966.9 | 8,477.0 | 1,525.9 | 6,951.1 | 635.8 | 974.9 | 1,059.6 | 339.1 | 1,907.3 | 4,619.9 / 10.90% | 1.729466 | 2,671.3 |
| 7 | 44,451.3 | 11,112.8 | 3,333.8 | 7,779.0 | 1,555.8 | 6,223.2 | 666.8 | 1,111.3 | 1,244.6 | 311.2 | 1,778.1 | 4,000.6 / 9.00% | 1.894803 | 2,111.4 |
| 8 | 46,179.0 | 10,621.2 | 3,463.4 | 7,157.7 | 1,503.1 | 5,654.6 | 692.7 | 1,200.7 | 1,385.4 | 277.1 | 1,616.3 | 3,576.6 / 7.75% | 2.075947 | 1,722.9 |
| 9 | 47,524.4 | 9,504.9 | 3,802.0 | 5,702.9 | 1,197.6 | 4,505.3 | 712.9 | 1,283.2 | 1,520.8 | 237.6 | 1,425.7 | 2,604.3 / 5.48% | 2.274407 | 1,145.1 |
| 10 | 48,552.3 | 8,739.4 | 3,884.2 | 4,855.2 | 1,019.6 | 3,835.6 | 728.3 | 1,359.5 | 1,602.2 | 194.2 | 1,213.8 | 2,184.9 / 4.50% | 2.491840 | 876.8 |

| T | NWC | Net PP&E | Other operating capital | Invested capital | Debt |
|---|---:|---:|---:|---:|---:|
| 1 | 5,400.5 | 705.0 | 7,778.5 | 13,884.1 | 0 |
| 2 | 4,385.7 | 705.0 | 8,920.2 | 14,010.9 | 0 |
| 3 | 4,385.7 | 705.0 | 10,447.7 | 15,538.4 | 0 |
| 4 | 4,566.3 | 705.0 | 12,253.6 | 17,524.8 | 0 |
| 5 | 4,883.7 | 744.7 | 14,237.5 | 19,865.9 | 0 |
| 6 | 5,222.8 | 829.4 | 16,144.8 | 22,197.0 | 0 |
| 7 | 5,533.9 | 962.8 | 17,922.9 | 24,419.6 | 0 |
| 8 | 5,811.0 | 1,147.5 | 19,539.1 | 26,497.7 | 0 |
| 9 | 6,048.6 | 1,385.1 | 20,964.9 | 28,398.6 | 0 |
| 10 | 6,242.8 | 1,627.9 | 22,178.7 | 30,049.4 | 0 |

| Terminal/value item | O4 |
|---|---:|
| Revenue / GM / operating margin | 49,523.3 / 18.00% / 10.00% |
| NI / D&A / capex | 3,912.3 / 1,386.7 / 1,634.3 |
| NWC / WC investment / other | 6,367.7 / 124.9 / 1,238.1 |
| Net investment / owner cash | 1,610.6 / **2,301.8** |
| Reinvestment rate / RONC / BS RONC | 41.17% / **4.86%** / **4.76%** |
| Terminal IC / ROIC | 31,660.0 / 12.68% |
| PV explicit / TV10 / PV terminal | 13,912.0 / 30,446.9 / 12,218.6 |
| Excess assets / unfloored equity | 4,398.0 / 30,528.6 |
| Per-share / zero-borrowing value | **$202.18 / $202.18** |

## O5 — Execution Fracture, 5%

Demand and contracts remain, but a node-yield, qualification or Kioxia supply failure prevents delivery. Sandisk obtains substantially all NAND wafers through Flash Ventures and must bear half of fixed costs even when it does not take output. [FY2026 Form 10-K, Risk Factors pp. 18–21 and Note 10](https://www.sec.gov/Archives/edgar/data/2023554/000162828026057406/sndk-20260703.htm).

The trough bridge is **4.99% NI + 2.00% D&A − 2.00% capex − (2.00%) WC investment − 4.50% other reinvestment = 2.49%**.

| T / end date | DC V/P; revenue | Edge V/P; revenue | Consumer V/P; revenue | Total; growth | GM/opex/tax/SBC | D&A/capex/WC/other |
|---|---|---|---|---:|---|---|
| 1 / 2027-11-15 | (15%)/(10%); 15,739.3 | (20%)/(5%); 18,990.3 | (15%)/(10%); 1,301.2 | 36,030.8; (18.34%) | 25/10/15/1.5 | 1.5/2/(2)/4.5 |
| 2 / 2028-11-15 | (5%)/(5%); 14,204.7 | (5%)/(5%); 17,138.7 | (5%)/(5%); 1,174.4 | 32,517.8; (9.75%) | 13.3/7.5/14/1.5 | 2/2/(2)/4.5 |
| 3 / 2029-11-15 | 10%/3%; 16,093.9 | 10%/3%; 19,418.2 | 8%/2%; 1,293.7 | 36,805.8; 13.19% | 20/7.5/15/1.5 | 2/2.2/0.5/5.5 |
| 4 / 2030-11-15 | 12%/3%; 18,565.9 | 12%/3%; 22,400.8 | 10%/2%; 1,451.5 | 42,418.2; 15.25% | 28/7.5/18/1.5 | 2/2.4/1/6 |
| 5 / 2031-11-15 | 10%/1%; 20,626.7 | 10%/1%; 24,887.3 | 8%/0%; 1,567.6 | 47,081.7; 10.99% | 32/7.5/19/1.5 | 2.2/2.5/1/6 |
| 6 / 2032-11-15 | 8%/0%; 22,276.9 | 8%/0%; 26,878.3 | 6%/0%; 1,661.7 | 50,816.9; 7.93% | 34/7.5/20/1.5 | 2.3/2.7/1/5.5 |
| 7 / 2033-11-15 | 6%/(1%); 23,377.4 | 6%/(1%); 28,206.1 | 5%/(1%); 1,727.3 | 53,310.8; 4.91% | 32/7.5/21/1.5 | 2.5/3/0.8/5 |
| 8 / 2034-11-15 | 4%/(1%); 24,069.3 | 4%/(1%); 29,041.0 | 4%/(1%); 1,778.4 | 54,888.8; 2.96% | 28/8/21/1.5 | 2.6/3.2/0.7/4.5 |
| 9 / 2035-11-15 | 3%/(1%); 24,543.5 | 3%/(1%); 29,613.1 | 3%/(1%); 1,813.5 | 55,970.1; 1.97% | 24/8/21/1.5 | 2.7/3.4/0.6/4 |
| 10 / 2036-11-15 | 3%/(1%); 25,027.0 | 3%/(1%); 30,196.5 | 2%/(1%); 1,831.2 | 57,054.7; 1.94% | 22/8/21/1.5 | 2.8/3.5/0.5/3.5 |

| T | Revenue | Gross profit | Opex | Operating income | Tax | Net income | SBC | D&A | Capex | WC | Other | Owner cash / margin | DF | PV |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---|---:|---:|
| 1 | 36,030.8 | 9,007.7 | 3,603.1 | 5,404.6 | 810.7 | 4,593.9 | 540.5 | 540.5 | 720.6 | (720.6) | 1,621.4 | 3,513.0 / 9.75% | 1.095600 | 3,206.5 |
| 2 | 32,517.8 | 4,324.9 | 2,438.8 | 1,886.0 | 264.0 | 1,622.0 | 487.8 | 650.4 | 650.4 | (650.4) | 1,463.3 | 809.0 / 2.49% | 1.200339 | 674.0 |
| 3 | 36,805.8 | 7,361.2 | 2,760.4 | 4,600.7 | 690.1 | 3,910.6 | 552.1 | 736.1 | 809.7 | 184.0 | 2,024.3 | 1,628.7 / 4.43% | 1.315092 | 1,238.4 |
| 4 | 42,418.2 | 11,877.1 | 3,181.4 | 8,695.7 | 1,565.2 | 7,130.5 | 636.3 | 848.4 | 1,018.0 | 424.2 | 2,545.1 | 3,991.6 / 9.41% | 1.440815 | 2,770.3 |
| 5 | 47,081.7 | 15,066.1 | 3,531.1 | 11,535.0 | 2,191.7 | 9,343.4 | 706.2 | 1,035.8 | 1,177.0 | 470.8 | 2,824.9 | 5,906.4 / 12.55% | 1.578556 | 3,741.6 |
| 6 | 50,816.9 | 17,277.7 | 3,811.3 | 13,466.5 | 2,693.3 | 10,773.2 | 762.3 | 1,168.8 | 1,372.1 | 508.2 | 2,794.9 | 7,266.8 / 14.30% | 1.729466 | 4,201.8 |
| 7 | 53,310.8 | 17,059.4 | 3,998.3 | 13,061.1 | 2,742.8 | 10,318.3 | 799.7 | 1,332.8 | 1,599.3 | 426.5 | 2,665.5 | 6,959.7 / 13.06% | 1.894803 | 3,673.1 |
| 8 | 54,888.8 | 15,368.9 | 4,391.1 | 10,977.8 | 2,305.3 | 8,672.4 | 823.3 | 1,427.1 | 1,756.4 | 384.2 | 2,470.0 | 5,488.9 / 10.00% | 2.075947 | 2,644.0 |
| 9 | 55,970.1 | 13,432.8 | 4,477.6 | 8,955.2 | 1,880.6 | 7,074.6 | 839.6 | 1,511.2 | 1,903.0 | 335.8 | 2,238.8 | 4,108.2 / 7.34% | 2.274407 | 1,806.3 |
| 10 | 57,054.7 | 12,552.0 | 4,564.4 | 7,987.7 | 1,677.4 | 6,310.3 | 855.8 | 1,597.5 | 1,996.9 | 285.3 | 1,996.9 | 3,628.7 / 6.36% | 2.491840 | 1,456.2 |

| T | NWC | Net PP&E | Other operating capital | Invested capital | Debt |
|---|---:|---:|---:|---:|---:|
| 1 | 5,864.4 | 885.2 | 8,067.4 | 14,816.9 | 0 |
| 2 | 5,214.0 | 885.2 | 9,530.7 | 15,629.9 | 0 |
| 3 | 5,398.1 | 958.8 | 11,555.0 | 17,911.8 | 0 |
| 4 | 5,822.2 | 1,128.4 | 14,100.1 | 21,050.8 | 0 |
| 5 | 6,293.1 | 1,269.7 | 16,925.0 | 24,487.7 | 0 |
| 6 | 6,801.2 | 1,473.0 | 19,719.9 | 27,994.1 | 0 |
| 7 | 7,227.7 | 1,739.5 | 22,385.5 | 31,352.7 | 0 |
| 8 | 7,611.9 | 2,068.8 | 24,855.5 | 34,536.2 | 0 |
| 9 | 7,947.8 | 2,460.6 | 27,094.3 | 37,502.6 | 0 |
| 10 | 8,233.0 | 2,860.0 | 29,091.2 | 40,184.2 | 0 |

| Terminal/value item | O5 |
|---|---:|
| Revenue / GM / operating margin | 58,195.8 / 22.00% / 14.00% |
| NI / D&A / capex | 6,436.5 / 1,629.5 / 2,036.9 |
| NWC / WC investment / other | 8,397.7 / 164.7 / 2,036.9 |
| Net investment / owner cash | 2,608.9 / **3,827.6** |
| Reinvestment rate / RONC / BS RONC | 40.53% / **4.93%** / **4.84%** |
| Terminal IC / ROIC | 42,793.1 / 15.51% |
| PV explicit / TV10 / PV terminal | 25,412.3 / 50,629.3 / 20,318.0 |
| Excess assets / unfloored equity | 4,398.0 / 50,128.3 |
| Per-share / zero-borrowing value | **$331.98 / $331.98** |

## Terminal tests, limitations and valuation interpretation

Period-10 revenue growth is 2.23%, 2.19%, 1.68%, 2.16% and 1.94% for O1–O5, respectively—each within 0.32 percentage point of the 2% terminal rate.

| Outcome | Terminal reinvestment rate | \(g/\) reinvestment rate | Balance-sheet incremental return | \(r\) | Whole-capital ROIC |
|---|---:|---:|---:|---:|---:|
| O1 | 26.27% | 7.61% | 7.47% | 9.56% | 21.37% |
| O2 | 27.07% | 7.39% | 7.24% | 9.56% | 20.19% |
| O3 | 31.52% | 6.35% | 6.22% | 9.56% | 12.32% |
| O4 | 41.17% | 4.86% | 4.76% | 9.56% | 12.68% |
| O5 | 40.53% | 4.93% | 4.84% | 9.56% | 15.51% |

Every marginal terminal return is below \(r\), so no structural moat is used to support value-creating perpetual reinvestment. Whole-capital ROIC remains above the hurdle because it includes legacy capital carried at accounting values; it is not the modeled return on new capital. The period-8 terminal sensitivity is therefore important: omitting the post-2034 fade would increase the weighted value materially.

The principal limitations are:

- Contract-level pricing, expiries, remedies and customer allocation are undisclosed.
- Sandisk’s share of the announced Japan investment is not allocated; “other reinvestment” is consequently the least certain major cash-flow input.
- The October 2 balance sheet is used as a November 15 proxy because the intervening cash change is not filed.
- Nanya is added at reported fair value without a lock-up, tax or market-risk discount because the policy directs excess assets to enter at their amount.
- Tax rates after holiday expiry depend on jurisdictional profit mix, Pillar Two, CAMT and unresolved tax positions.
- No share repurchase accretion is modeled, even though authorization remains; the diluted share count stays fixed.
- All unfloored equity values are positive, so the common-equity floor does not bind.

## Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | HBF Platform | 10% | **$2,107.16** |
| O2 | Contracted Reset | 40% | **$1,778.78** |
| O3 | Capacity Rebalance | 35% | **$693.27** |
| O4 | Contract Unwind | 10% | **$202.18** |
| O5 | Execution Fracture | 5% | **$331.98** |
| **Weighted** | **Scenario value** | **100%** | **$1,201.69** |