**Constants — `r = 4.88% + 4.41% = 9.29%`**: Treasury nominal 10-year par yield, November 9, 2026, 4.88%; Damodaran trailing-12-month adjusted-payout U.S. implied ERP, November 1, 2026, 4.41%; valuation date November 9, 2026; SPCX Class A common stock listed on Nasdaq and Nasdaq Texas; diluted shares 14,231.063709 million; excess assets $67.378 billion; opening debt $38.844 billion; opening invested capital $148.234 billion; `L = $38.844/$148.234 = 26.204514%`; schedules are USD billions except per-share values, subscribers, launch counts, GW, ARPU, and stated percentages.

# SPCX model stage

The scenario-weighted value is **$76.88 per Class A share**. This is a probability-weighted scenario value, not a market-price target or statistical expectation. No market quotation, consensus forecast, analyst target, or reverse DCF entered the model.

All forecast figures and values are derived amounts from the sourced facts and labeled judgments below. The reproducible decimal-arithmetic model is [03-model-dcf.ps1](C:/Users/Dylan/projects/company-reports/SPCX/SPCX-20261109T234032Z-476b/workings/03-model-dcf.ps1). Its decimal sanity check returned `10/4 = 2.5`, and outcome probabilities sum to exactly `1.000000000000`.

## Primary evidence

Sources were retrieved November 9, 2026, 18:09–18:23 Central Time.

- **S1 — U.S. Treasury, “Daily Treasury Par Yield Curve Rates.”** November 9, 2026 row, 10-year column: 4.88%. [Official table, lines 562–567 and 783](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value=2026&type=daily_treasury_yield_curve).
- **S2 — Aswath Damodaran, “Equity Risk Premiums.”** November 1, 2026 implied ERP: 4.41%, trailing 12 months with adjusted payout. [Damodaran Online, Equity Risk Premiums section](https://pages.stern.nyu.edu/adamodar/New_Home_Page/home.htm).
- **S3 — Space Exploration Technologies Corp., Form 10-Q for September 30, 2026.** Cover page and security at p. 1; balance sheet p. 4; operations p. 5; cash flows p. 9; revenue and customer concentration pp. 12–13; debt Note 9 pp. 17–21; EPS and SBC Notes 13–14 pp. 26–28; tax and commitments Notes 15–16 pp. 28–29; spectrum and liquidity MD&A pp. 53–55. [SEC filing](https://www.sec.gov/Archives/edgar/data/1181412/000162828026066880/spcx-20260930.htm).
- **S4 — SpaceX, “SpaceX Reports Third Quarter 2026 Results.”** Consolidated and segment results, operating drivers, D&A and capex, pp. 3–7. [SEC-furnished earnings release](https://www.sec.gov/Archives/edgar/data/1181412/000162828026066482/spaceexplorationtechnologi.htm).
- **S5 — SpaceX, “Third Quarter 2026 Webcast,” October 20, 2026.** Starship and compute targets pp. 1–3; Starlink and segment economics pp. 3–7; guidance and backlog p. 7; funding pp. 8–9; compute allocation p. 11. [Official transcript](https://s21.q4cdn.com/184289198/files/content_files/SpaceX-Third-Quarter-2026-Webcast-Transcript.pdf).
- **S6 — SpaceX, final IPO prospectus, June 11, 2026.** Audited statements pp. F-6–F-9; compute-services agreement p. 147; business and risk factors pp. 130–225. [SEC Form 424B4](https://www.sec.gov/Archives/edgar/data/1181412/000162828026042639/spaceexplorationtechnologi.htm).
- **S7 — SpaceX, Form 8-K, October 24, 2026.** Item 8.01: binding GPU finance-lease commitment, approximately $40 billion of principal, five-to-5.25-year schedules, deliveries expected in first-half 2027. [SEC filing](https://www.sec.gov/Archives/edgar/data/1181412/000110465926118614/tm2628247d1_8k.htm).
- **S8 — SpaceX IPO materials and risk supplement.** Roadmap slide 16; Australian Supplement risk paragraphs 1.1–1.5: orbital-compute deployment as early as 2028, full reuse required for attractive economics, no prior orbital-compute operations, and profitability may never occur. [SEC free-writing prospectus](https://www.sec.gov/Archives/edgar/data/1181412/000162828026040610/spacexfwp.htm).
- **S9 — Congressional Budget Office, “The Budget and Economic Outlook: 2026 to 2036.”** Table D-1/interactive data: nominal GDP of $45.431 trillion in 2035 and $47.147 trillion in 2036. [CBO data](https://www.cbo.gov/publication/61914).

## Rate, opening balance sheet, and shares

The common hurdle is calculated without intermediate rounding:

\[
r=0.0488+0.0441=0.0929
\]

The opening operating balance sheet is:

\[
\begin{aligned}
\text{Operating liabilities}&=77.277-38.844=38.433\\
\text{Invested capital}&=254.045-67.378-38.433=148.234\\
L&=38.844/148.234=26.204514\%
\end{aligned}
\]

This construction retains the research-stage $25 billion minimum operating cash balance in invested capital and removes only the identified $67.378 billion of excess cash, investments, digital assets, and unconsolidated interests. Restricted amounts remain operating assets.

Diluted shares are:

\[
13{,}581.063709+158+350+142=14{,}231.063709\text{ million}
\]

The first term is October 15 Class A plus Class B shares outstanding; the remaining 650 million are outstanding options and RSUs. Performance awards whose conditions were unmet are excluded. These inputs come from S3, cover page and Notes 13–14.

## Baseline and historical constraints

The research-stage TTM baseline was:

| Line | TTM |
|---|---:|
| Revenue | 32.043 |
| Net income attributable to common | (3.431) |
| D&A | 10.851 |
| Capex | 54.960 |
| Working-capital investment | (2.009) |
| Other identified reinvestment | 0.866 |
| Net borrowing | 16.253 |
| Owner cash before net borrowing | (46.397) |
| Owner cash after net borrowing | (30.144) |

Historical ratios from the audited statements were:

| Period | Operating margin | Capex / revenue | D&A / revenue | WC investment / revenue | SBC / revenue |
|---|---:|---:|---:|---:|---:|
| 2023 | (33.744%) | 42.505% | 25.368% | (19.313%) | 6.537% |
| 2024 | 3.325% | 79.650% | 27.285% | (11.937%) | 5.594% |
| 2025 | (13.864%) | 111.047% | 35.884% | (11.187%) | 10.426% |
| TTM derived | (2.085%) | 171.520% | 33.864% | (6.270%) | 14.780% |

Negative working-capital investment is a cash source, mainly advance/deferred-revenue funding. The TTM operating return using latest invested capital is a derived negative 0.451%:

\[
-0.668/148.234=-0.450639\%
\]

No longer comparable historical invested-capital series can be established reliably because the audited statements were retrospectively recast for common-control combinations and the latest period contains large acquisitions. This limits the historical ROIC comparison.

The forecast excludes impairment, restructuring, debt-extinguishment gains/losses, digital-asset marks, unconsolidated-investment marks, and interest income on excess assets. It also removes the estimated $157.44 million Q3 tariff-refund benefit. Acquisition-related SBC is **not** added back; it remains in operating expense.

## Model conventions and assumption register

Owner cash in every operating outcome is:

\[
\text{NI common}+\text{D\&A}-\text{capex}-\Delta WC-\text{other reinvestment}+\text{net borrowing}
\]

SBC is already expensed in operating income and is never added back.

| ID | Assumption | Value and outcomes | Evidence and uncertainty |
|---|---|---|---|
| A1 | Equity hurdle | 9.29% for O1–O5 and every forecast/terminal period | S1 and S2; sourced fact and derived sum. |
| A2 | Opening capital structure | IC $148.234bn; debt $38.844bn; `L=26.204514%` | S3 balance sheet; derived. |
| A3 | Financing share | Every operating period and terminal year uses `net borrowing=L×net investment` | Required common policy. Although management described multiple debt pools, no primary evidence specifies a different lender-funded share by outcome. |
| A4 | Interest | 6.30% P1–P2; 6.25% P3–P4; 6.20% P5–P6; 6.10% P7–P10 | S3 Note 9: SpaceX Notes effective rate 6.072%, other financing 6.3%, no variable-rate debt at September 30. Existing maturities are refinanced at this sustainable range. |
| A5 | Tax | 21% on positive pretax income; zero benefit on losses | S3 Note 15: federal statutory rate 21%; valuation allowances made reported effective rates unstable. |
| A6 | Space revenue | Customer launches × revenue per launch + development revenue | Q3 had 12 customer launches and $1.767bn segment revenue; S4 pp. 4–5. Volumes and prices after P1 are outcome judgments. |
| A7 | Connectivity revenue | Average subscribers × monthly ARPU × 12 + enterprise/government/mobile revenue | Q3: 13.6m subscribers, $69 ARPU, $2.127bn quarterly enterprise/government revenue; S4 pp. 5–6. |
| A8 | SI revenue | Average energized GW × annual revenue/GW + applications/advertising | Q3: 1.7GW and $7.560bn revenue. Management targeted 2.5–3GW at 2026 year-end and about 13GW at 2027 year-end; S4 and S5 pp. 2 and 6–7. |
| A9 | Signed compute demand | Anthropic contributes evidence for near-term demand, not contractual captivity | $1.25bn/month through May 2029, but terminable by either party on 90 days’ notice after three months; S6 p. 147. |
| A10 | P1 capex | O1/O2 $145bn; O3 $90bn; O4 $160bn; O5 $170bn | Q3 annualized capex was $78.372bn; Q4 guidance annualizes to $140–160bn; $40bn GPU lease and compute target support large near-term investment. S4, S5 p. 7, S7. |
| A11 | D&A and SBC | D&A follows commissioned assets; SBC/revenue starts at 12%, falling to 2.5% in O1–O3 and 4% in O4 | Q3 annualized D&A $14.576bn; Q3 SBC $2.363bn and acquisition awards vest over about 2.8 years. S3 Notes 13–14 and S4. |
| A12 | Working capital | Early cash sources, followed by approximately 1% of incremental terminal revenue | Historical cash sources were 19.3%, 11.9%, and 11.2% of revenue in 2023–2025; Q3 deferred revenue remained material. S3 cash flow and S6 audited statements. |
| A13 | Spectrum and other reinvestment | $20.5bn in P2 in every solvent outcome; subsequent amounts vary by platform | S3 MD&A: approximately $19.6bn spectrum consideration, expected closing November 30, 2027. Because the required denominator is held constant, the $11.1bn equity consideration is charged as reinvestment rather than modeled as additional shares. This is a conservative convention and a limitation. |
| A14 | Terminal growth | O1–O3 3.7%; O4 1.0%; O5 none | CBO’s 2035–2036 nominal GDP growth is derived at 3.777157%; 3.7% is a judgment rounded down. O4 reflects structural impairment. |
| A15 | Terminal return on new capital | O1 14%; O2 9.29%; O3 11%; O4 5% | O2 earns only `r`; O4 destroys value. O1 and O3 rely on the research-stage **structural human-spaceflight and national-security trust/reputation moat**, supplemented in O1 by demonstrated full reuse and in O3 by retained government/aviation demand. Loss of certification, safety record, or procurement standing ends the premium. |
| A16 | Time-boxed moats | No perpetual premium is assigned merely for current authorizations or installed aircraft | FAA/FCC authorizations must be renewed; aviation switching costs end at contract/refit cycles. Terminal operations assume replacement licenses and contracts earned competitively, not continuation of a time-boxed monopoly. |
| A17 | O5 timing/recovery | Creditor-control event at P3; zero common recovery | Judgment based on the restructuring definition and junior position of common equity. Pre-event funding flows are included; the zero floor applies. |

The model does not reserve excess cash for operating shortfalls after adding it to equity value. Negative owner cash is valued as an owner contribution at `r`, with no share-count increase.

Cash flows from September 30 through November 9, 2026 are already past on the valuation date. Because no intervening balance sheet exists, the opening September 30 invested capital, debt, and excess assets are carried unchanged to November 9. The model counts only receipts and expenditures after November 9. P1 therefore comprises approximately 52 days of Q4 2026, Q1–Q3 2027, and 40 days of Q4 2027.

## Period 1 reconciliation

Common comparison points are:

- Latest-quarter annualized revenue: `$14.575×4=$58.300bn`.
- Q3 adjusted operating margin: `(2.791−0.03×5.248)/14.575=18.069%`, removing the estimated tariff refund.
- Latest-quarter annualized capex: `$19.593×4=$78.372bn`.
- Latest-quarter annualized D&A: `($0.185+$0.986+$2.473)×4=$14.576bn`.
- Q3 effective tax rate: negative 9.7%, distorted by a $449 million valuation-allowance release.
- Management evidence: Q1 2027 revenue guidance of $33–37bn, Q4 capex guidance of $35–40bn, approximately $42bn of backlog expected within one year, $100bn December ARR target, and 2.5–3GW year-end/approximately 13GW 2027 targets. S5 pp. 7–9.

| Outcome | Line | Outcome P1 | Guidance or company indication | Latest quarter annualized, adjusted | Signed contract or management target |
|---|---|---:|---|---:|---|
| O1 | Revenue | 135.5 | Q1 annualized proxy 132–148 | 58.3 | $100bn December ARR; $42bn backlog within one year |
| O1 | Operating margin | 14.34% | No operating-margin guidance | 18.07% | Q4 gross margin expected near Q2 |
| O1 | Capex | 145.0 | Q4 annualized proxy 140–160 | 78.4 | 13GW end-2027 compute target |
| O1 | D&A | 22.0 | None | 14.6 | New compute assets entering service |
| O1 | Tax | 21% of positive pretax | None | (9.7%) reported effective | Federal statutory rate 21% |
| O2 | Revenue | 135.5 | Q1 annualized proxy 132–148 | 58.3 | Same; Anthropic annualized fee $15bn |
| O2 | Operating margin | 14.34% | No operating-margin guidance | 18.07% | Compute deployment/payback comments |
| O2 | Capex | 145.0 | Q4 annualized proxy 140–160 | 78.4 | 13GW and GPU lease |
| O2 | D&A | 22.0 | None | 14.6 | Commissioned terrestrial compute |
| O2 | Tax | 21% | None | (9.7%) | Statutory rate |
| O3 | Revenue | 110.0 | Q1 annualized proxy 132–148 | 58.3 | $100bn December ARR |
| O3 | Operating margin | 8.57% | No operating-margin guidance | 18.07% | No comparable target |
| O3 | Capex | 90.0 | Q4 annualized proxy 140–160 | 78.4 | Guided Q4 followed by SI retrenchment |
| O3 | D&A | 18.0 | None | 14.6 | Existing compute/constellation assets |
| O3 | Tax | 21% | None | (9.7%) | Statutory rate |
| O4 | Revenue | 130.0 | Q1 annualized proxy 132–148 | 58.3 | $100bn December ARR |
| O4 | Operating margin | 10.60% | No operating-margin guidance | 18.07% | No comparable target |
| O4 | Capex | 160.0 | Q4 annualized proxy 140–160 | 78.4 | Continued 13GW/Terafab build |
| O4 | D&A | 22.0 | None | 14.6 | Heavy commissioning |
| O4 | Tax | 21% | None | (9.7%) | Statutory rate |
| O5 | Revenue | 119.0 | Q1 annualized proxy 132–148 | 58.3 | Contract demand exists before distress |
| O5 | Operating margin | (0.90%) | No operating-margin guidance | 18.07% | No comparable target |
| O5 | Capex | 170.0 | Q4 annualized proxy 140–160 | 78.4 | Commitments continue before default |
| O5 | D&A | 22.0 | None | 14.6 | Existing build enters service |
| O5 | Tax | 0% benefit | None | (9.7%) | Losses receive no modeled benefit |

Deviations requiring explanation:

- O1/O2 revenue is 3.2% below the annualized guidance midpoint but 132% above the Q3 run rate. The Q1 guidance, backlog, compute commissioning, and December ARR target support the step-up.
- O3 revenue is 21.4% below the annualized Q1 midpoint because the outcome assumes the guided quarter occurs but subsequent SI investment is curtailed.
- O4 is 7.1% below the annualized Q1 midpoint; near-term contracts ramp, but utilization and pricing weaken later in P1.
- O5 is 15.0% below that midpoint because distress begins after the guided quarter.
- Every P1 margin differs by more than 10% from the adjusted Q3 run rate. O1/O2 retain elevated SBC and start-up expense; O3 bears retrenchment expense; O4 suffers underutilization; O5 includes pre-default disruption.
- O1/O2 capex matches the annualized Q4 range. O3 includes the guided Q4 portion followed by retrenchment. O4/O5 assume commitments continue or accelerate.
- D&A exceeds the run rate because compute, satellite, and launch assets under construction enter service.
- The 21% normalized tax assumption replaces the one-time valuation-allowance-driven Q3 effective rate.

# O1 — Orbital platform

**Summary.** Full-stack reuse reaches three paid missions by P6; production orbital compute begins in P3 and has two paying customers by P5; orbital capital cash turns positive in P7. Revenue reaches $1.545 trillion in P10, P10 owner cash is $311.2 billion or 20.14% of revenue, and the value is **$189.01/share**. With forecast net borrowing set to zero and opening debt held/refinanced, value is **$170.22/share**.

Segment revenue formulas use the displayed physical drivers; development revenue, enterprise/government revenue, and application revenue are the respective residuals.

### Drivers and segment revenue

| P | End | Customer launches | $m/launch | Space rev. | Subs. m | ARPU | Connectivity rev. | Avg. GW | $bn/GW | Terrestrial SI rev. | Orbital rev. | Total rev. |
|---|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2027-11-09 | 48 | 135 | 7.5 | 18 | 70 | 28.0 | 5 | 15.0 | 100.0 | — | 135.5 |
| 2 | 2028-11-09 | 55 | 140 | 10.0 | 21 | 69 | 42.0 | 12 | 13.0 | 188.0 | — | 240.0 |
| 3 | 2029-11-09 | 65 | 145 | 14.0 | 24 | 68 | 60.0 | 20 | 12.0 | 286.0 | 10.0 | 370.0 |
| 4 | 2030-11-09 | 78 | 150 | 20.0 | 27 | 67 | 85.0 | 28 | 11.0 | 405.0 | 50.0 | 560.0 |
| 5 | 2031-11-09 | 92 | 155 | 28.0 | 30 | 66 | 115.0 | 35 | 10.0 | 500.0 | 117.0 | 760.0 |
| 6 | 2032-11-09 | 110 | 160 | 38.0 | 32 | 66 | 150.0 | 39 | 9.5 | 500.0 | 162.0 | 850.0 |
| 7 | 2033-11-09 | 130 | 165 | 50.0 | 34 | 65 | 190.0 | 42 | 9.5 | 520.0 | 290.0 | 1,050.0 |
| 8 | 2034-11-09 | 150 | 170 | 65.0 | 35 | 65 | 230.0 | 44 | 9.5 | 550.0 | 435.0 | 1,280.0 |
| 9 | 2035-11-09 | 170 | 175 | 82.0 | 35 | 65 | 270.0 | 46 | 9.5 | 580.0 | 543.0 | 1,475.0 |
| 10 | 2036-11-09 | 185 | 180 | 95.0 | 30 | 65 | 300.0 | 48 | 9.5 | 620.0 | 530.0 | 1,545.0 |

P10 growth is 4.75%, 1.05 points above terminal `g`.

### Income statement

| P | Revenue | Op. margin | EBIT | Interest | Tax | NI common | SBC, included |
|---|---:|---:|---:|---:|---:|---:|---:|
| 1 | 135.5 | 14.34% | 19.4 | 2.4 | 3.6 | 13.4 | 16.3 |
| 2 | 240.0 | 18.40% | 44.2 | 4.4 | 8.3 | 31.4 | 19.2 |
| 3 | 370.0 | 17.89% | 66.2 | 7.1 | 12.4 | 46.7 | 22.2 |
| 4 | 560.0 | 18.18% | 101.8 | 9.7 | 19.4 | 72.8 | 28.0 |
| 5 | 760.0 | 20.43% | 155.3 | 12.3 | 30.0 | 112.9 | 30.4 |
| 6 | 850.0 | 25.40% | 215.9 | 14.5 | 42.3 | 159.1 | 29.8 |
| 7 | 1,050.0 | 27.10% | 284.6 | 15.9 | 56.4 | 212.3 | 31.5 |
| 8 | 1,280.0 | 30.16% | 386.1 | 17.2 | 77.5 | 291.4 | 32.0 |
| 9 | 1,475.0 | 31.39% | 463.0 | 18.4 | 93.4 | 351.2 | 36.9 |
| 10 | 1,545.0 | 32.86% | 507.7 | 19.7 | 102.5 | 385.5 | 38.6 |

### Owner-cash bridge, operating balance sheet, and discounting

| P | NI | D&A | Capex | WC inv. | Other reinv. | Net inv. | Net borrowing | OCF pre-NB | Owner cash | Closing IC | Closing debt | DF | PV |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 13.4 | 22.0 | 145.0 | (6.0) | 2.0 | 119.0 | 31.2 | (105.6) | (74.4) | 267.2 | 70.0 | 1.092900 | (68.1) |
| 2 | 31.4 | 45.0 | 190.0 | (2.0) | 20.5 | 163.5 | 42.8 | (132.1) | (89.3) | 430.7 | 112.9 | 1.194430 | (74.7) |
| 3 | 46.7 | 75.0 | 230.0 | (1.3) | 5.0 | 158.7 | 41.6 | (112.0) | (70.4) | 589.4 | 154.5 | 1.305393 | (53.9) |
| 4 | 72.8 | 105.0 | 260.0 | 1.9 | 10.0 | 166.9 | 43.7 | (94.1) | (50.4) | 756.3 | 198.2 | 1.426664 | (35.3) |
| 5 | 112.9 | 130.0 | 250.0 | 2.0 | 15.0 | 137.0 | 35.9 | (24.1) | 11.8 | 893.3 | 234.1 | 1.559201 | 7.6 |
| 6 | 159.1 | 150.0 | 230.0 | 0.9 | 20.0 | 100.9 | 26.4 | 58.2 | 84.7 | 994.2 | 260.5 | 1.704051 | 49.7 |
| 7 | 212.3 | 165.0 | 220.0 | 2.0 | 25.0 | 82.0 | 21.5 | 130.3 | 151.8 | 1,076.2 | 282.0 | 1.862357 | 81.5 |
| 8 | 291.4 | 175.0 | 215.0 | 2.3 | 30.0 | 72.3 | 18.9 | 219.1 | 238.0 | 1,148.5 | 301.0 | 2.035370 | 116.9 |
| 9 | 351.2 | 180.0 | 230.0 | 1.7 | 30.0 | 81.7 | 21.4 | 269.5 | 290.9 | 1,230.2 | 322.4 | 2.224456 | 130.8 |
| 10 | 385.5 | 180.0 | 250.0 | 0.8 | 30.0 | 100.8 | 26.4 | 284.8 | 311.2 | 1,331.0 | 348.8 | 2.431108 | 128.0 |

### Partition tests

Thresholds: no default; at least three paid fully reused missions and two orbital customers by P6; production service persists; orbital capital-cash proxy positive for two consecutive periods by P10. `Tech`, `Cash2`, and `Pass` are binary.

| P | Default | Reused missions | Orbital customers | Orbital capital cash | Tech | Cash2 | OCF pre-NB | OCF2 | SI customers / largest | SI capital cash | SI2 | Pass |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---|---:|---:|---:|
| 1 | 0 | 0 | 0 | — | 0 | 0 | (105.6) | 0 | 2 / 35% | (90.6) | 0 | 0 |
| 2 | 0 | 0 | 0 | — | 0 | 0 | (132.1) | 0 | 3 / 30% | (92.3) | 0 | 0 |
| 3 | 0 | 0 | 1 | (29.3) | 0 | 0 | (112.0) | 0 | 4 / 25% | (60.8) | 0 | 0 |
| 4 | 0 | 1 | 1 | (66.5) | 0 | 0 | (94.1) | 0 | 5 / 22% | (3.9) | 0 | 0 |
| 5 | 0 | 2 | 2 | (72.4) | 0 | 0 | (24.1) | 0 | 6 / 20% | 65.0 | 0 | 0 |
| 6 | 0 | 3 | 2 | (34.9) | 1 | 0 | 58.2 | 0 | 7 / 18% | 99.0 | 1 | 0 |
| 7 | 0 | 5 | 3 | 5.0 | 1 | 0 | 130.3 | 1 | 8 / 16% | 123.6 | 1 | 0 |
| 8 | 0 | 8 | 4 | 64.5 | 1 | 1 | 219.1 | 1 | 9 / 15% | 154.3 | 1 | 0 |
| 9 | 0 | 12 | 5 | 113.4 | 1 | 1 | 269.5 | 1 | 10 / 14% | 153.9 | 1 | 0 |
| 10 | 0 | 16 | 6 | 127.0 | 1 | 1 | 284.8 | 1 | 11 / 13% | 151.9 | 1 | **1** |

**Overlap finding:** this path also satisfies O2’s terrestrial customer, SI capital-cash, and consolidated cash tests from P7. The partition still assigns it to O1 because the orbital test is evaluated first.

### Terminal and valuation

| Item | Amount |
|---|---:|
| Terminal revenue | 1,602.2 |
| Operating margin | 32.86% |
| D&A | 186.7 |
| Capex | 264.9 |
| WC investment | 0.6 |
| Other reinvestment | 31.1 |
| Net investment | 109.9 |
| Net borrowing | 28.8 |
| Owner cash | 318.0 |
| Reinvestment rate | 26.429% |
| Implied return on new capital | 14.000% |
| Balance-sheet operating return | 28.865% |
| Terminal value at P10 | 5,688.7 |
| PV of explicit flows | 282.5 |
| PV of terminal value | 2,340.0 |
| Excess assets | 67.4 |
| Equity value | 2,689.8 |
| Per share | **$189.01** |

The 14% return on new capital exceeds `r` by 4.71 points. It is justified only inside O1 by the research-stage structural safety/government trust moat plus demonstrated repeat reuse. The much higher 28.9% balance-sheet return is a warning: the representative path assumes exceptional utilization of already-built infrastructure and materially exceeds the negative historical return.

# O2 — Terrestrial platform

**Summary.** Orbital compute remains immaterial. Terrestrial SI diversifies beyond three customers, SI capital cash turns positive in P5, and consolidated owner cash before borrowing is positive for two periods by P6. P10 revenue is $810 billion and owner cash is $135.9 billion, or 16.78% of revenue. Value is **$87.07/share**, or **$73.37/share** with net borrowing set to zero.

### Drivers and segment revenue

| P | End | Launches | $m/launch | Space rev. | Subs. m | ARPU | Connectivity rev. | Avg. GW | $bn/GW | SI rev. | Total rev. |
|---|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2027-11-09 | 48 | 135 | 7.5 | 18 | 70 | 28.0 | 5 | 15.0 | 100.0 | 135.5 |
| 2 | 2028-11-09 | 52 | 140 | 9.0 | 20 | 69 | 40.0 | 11 | 13.0 | 176.0 | 225.0 |
| 3 | 2029-11-09 | 58 | 145 | 11.0 | 22 | 68 | 55.0 | 18 | 11.5 | 249.0 | 315.0 |
| 4 | 2030-11-09 | 65 | 150 | 14.0 | 24 | 67 | 72.0 | 25 | 10.5 | 324.0 | 410.0 |
| 5 | 2031-11-09 | 72 | 155 | 17.0 | 26 | 66 | 90.0 | 31 | 10.0 | 393.0 | 500.0 |
| 6 | 2032-11-09 | 80 | 160 | 20.0 | 27 | 66 | 110.0 | 36 | 9.8 | 455.0 | 585.0 |
| 7 | 2033-11-09 | 88 | 165 | 23.0 | 28 | 65 | 130.0 | 40 | 9.7 | 507.0 | 660.0 |
| 8 | 2034-11-09 | 95 | 170 | 26.0 | 28 | 65 | 148.0 | 42 | 9.6 | 551.0 | 725.0 |
| 9 | 2035-11-09 | 102 | 175 | 29.0 | 28 | 65 | 162.0 | 44 | 9.5 | 579.0 | 770.0 |
| 10 | 2036-11-09 | 108 | 180 | 32.0 | 28 | 65 | 175.0 | 45 | 9.5 | 603.0 | 810.0 |

P10 growth is 5.19%, 1.49 points above terminal `g`.

### Income statement

| P | Revenue | Op. margin | EBIT | Interest | Tax | NI common | SBC |
|---|---:|---:|---:|---:|---:|---:|---:|
| 1 | 135.5 | 14.34% | 19.4 | 2.4 | 3.6 | 13.4 | 16.3 |
| 2 | 225.0 | 18.49% | 41.6 | 4.4 | 7.8 | 29.4 | 18.0 |
| 3 | 315.0 | 21.39% | 67.4 | 6.6 | 12.8 | 48.0 | 18.9 |
| 4 | 410.0 | 25.10% | 102.9 | 8.4 | 19.8 | 74.6 | 20.5 |
| 5 | 500.0 | 27.83% | 139.2 | 9.8 | 27.2 | 102.2 | 20.0 |
| 6 | 585.0 | 29.79% | 174.3 | 10.8 | 34.3 | 129.1 | 20.5 |
| 7 | 660.0 | 31.54% | 208.1 | 11.3 | 41.3 | 155.5 | 19.8 |
| 8 | 725.0 | 32.22% | 233.6 | 12.0 | 46.5 | 175.1 | 18.1 |
| 9 | 770.0 | 31.36% | 241.5 | 12.8 | 48.0 | 180.7 | 19.3 |
| 10 | 810.0 | 30.71% | 248.7 | 13.7 | 49.4 | 185.7 | 20.3 |

### Owner-cash bridge, balance sheet, and discounting

| P | NI | D&A | Capex | WC | Other | Net inv. | Net borrow | OCF pre-NB | Owner cash | Closing IC | Debt | DF | PV |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 13.4 | 22.0 | 145.0 | (6.0) | 2.0 | 119.0 | 31.2 | (105.6) | (74.4) | 267.2 | 70.0 | 1.092900 | (68.1) |
| 2 | 29.4 | 45.0 | 165.0 | (1.8) | 20.5 | 138.7 | 36.3 | (109.3) | (73.0) | 405.9 | 106.4 | 1.194430 | (61.1) |
| 3 | 48.0 | 70.0 | 175.0 | (0.9) | 5.0 | 109.1 | 28.6 | (61.1) | (32.5) | 515.0 | 135.0 | 1.305393 | (24.9) |
| 4 | 74.6 | 92.0 | 175.0 | 1.0 | 5.0 | 89.0 | 23.3 | (14.3) | 9.0 | 604.0 | 158.3 | 1.426664 | 6.3 |
| 5 | 102.2 | 110.0 | 165.0 | 0.9 | 5.0 | 60.9 | 16.0 | 41.3 | 57.2 | 664.9 | 174.2 | 1.559201 | 36.7 |
| 6 | 129.1 | 120.0 | 150.0 | 0.9 | 10.0 | 40.9 | 10.7 | 88.3 | 99.0 | 705.7 | 184.9 | 1.704051 | 58.1 |
| 7 | 155.5 | 125.0 | 155.0 | 0.8 | 12.0 | 42.8 | 11.2 | 112.8 | 124.0 | 748.5 | 196.1 | 1.862357 | 66.6 |
| 8 | 175.1 | 130.0 | 165.0 | 0.7 | 15.0 | 50.7 | 13.3 | 124.5 | 137.7 | 799.1 | 209.4 | 2.035370 | 67.7 |
| 9 | 180.7 | 135.0 | 175.0 | 0.5 | 18.0 | 58.5 | 15.3 | 122.2 | 137.5 | 857.6 | 224.7 | 2.224456 | 61.8 |
| 10 | 185.7 | 140.0 | 185.0 | 0.4 | 22.0 | 67.4 | 17.7 | 118.3 | 135.9 | 925.0 | 242.4 | 2.431108 | 55.9 |

### Partition tests

Thresholds: no O5/O1; SI customers at least three; largest customer no more than 25%; SI capital cash and consolidated pre-borrowing owner cash positive for two consecutive periods.

| P | Default | O1 tech | SI customers | Largest customer | SI capital cash | SI2 | OCF pre-NB | OCF2 | Pass |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 0 | 0 | 2 | 35% | (90.6) | 0 | (105.6) | 0 | 0 |
| 2 | 0 | 0 | 3 | 28% | (77.4) | 0 | (109.3) | 0 | 0 |
| 3 | 0 | 0 | 4 | 24% | (49.7) | 0 | (61.1) | 0 | 0 |
| 4 | 0 | 0 | 5 | 22% | (7.8) | 0 | (14.3) | 0 | 0 |
| 5 | 0 | 0 | 6 | 20% | 40.0 | 0 | 41.3 | 0 | 0 |
| 6 | 0 | 0 | 7 | 18% | 83.9 | 1 | 88.3 | 1 | **1** |
| 7 | 0 | 0 | 8 | 17% | 107.4 | 1 | 112.8 | 1 | **1** |
| 8 | 0 | 0 | 9 | 16% | 121.0 | 1 | 124.5 | 1 | **1** |
| 9 | 0 | 0 | 10 | 15% | 118.9 | 1 | 122.2 | 1 | **1** |
| 10 | 0 | 0 | 11 | 14% | 115.1 | 1 | 118.3 | 1 | **1** |

### Terminal and valuation

| Item | Amount |
|---|---:|
| Terminal revenue | 840.0 |
| Operating margin | 30.71% |
| D&A / capex | 145.2 / 203.2 |
| WC / other reinvestment | 0.3 / 22.8 |
| Net investment / net borrowing | 81.2 / 21.3 |
| Owner cash | 132.2 |
| Reinvestment rate | 39.828% |
| Return on new capital | 9.290% |
| Balance-sheet operating return | 20.253% |
| Terminal value | 2,365.0 |
| PV explicit / terminal | 199.0 / 972.8 |
| Equity value | 1,239.2 |
| Per share | **$87.07** |

The new-capital return is set exactly equal to `r`; no durable terrestrial-compute moat is assumed. The higher balance-sheet return reflects utilization of prior sunk investment and is not extrapolated to new capital.

# O3 — Connectivity core

**Summary.** SI remains smaller and fails O2’s customer-diversification condition. Consolidated owner cash before borrowing turns positive in P4, and Connectivity plus Space supplies the majority of positive segment capital cash. P10 revenue is $364 billion and owner cash is $56.2 billion, or 15.43%. Value is **$40.91/share**, or **$36.10/share** with no new borrowing.

### Drivers and segment revenue

| P | End | Launches | $m/launch | Space rev. | Subs. m | ARPU | Connectivity rev. | Avg. GW | $bn/GW | SI rev. | Total rev. |
|---|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2027-11-09 | 48 | 135 | 7.5 | 18 | 70 | 28.0 | 4 | 14.0 | 74.5 | 110.0 |
| 2 | 2028-11-09 | 52 | 140 | 9.0 | 21 | 69 | 42.0 | 6 | 13.0 | 89.0 | 140.0 |
| 3 | 2029-11-09 | 58 | 145 | 11.0 | 24 | 68 | 60.0 | 7 | 12.0 | 99.0 | 170.0 |
| 4 | 2030-11-09 | 65 | 150 | 14.0 | 27 | 67 | 82.0 | 8 | 11.0 | 109.0 | 205.0 |
| 5 | 2031-11-09 | 72 | 155 | 17.0 | 30 | 66 | 105.0 | 8 | 10.5 | 118.0 | 240.0 |
| 6 | 2032-11-09 | 80 | 160 | 20.0 | 31 | 65 | 128.0 | 8 | 10.5 | 127.0 | 275.0 |
| 7 | 2033-11-09 | 88 | 165 | 23.0 | 31 | 64 | 150.0 | 8 | 10.5 | 132.0 | 305.0 |
| 8 | 2034-11-09 | 95 | 170 | 26.0 | 30 | 63 | 168.0 | 8 | 10.5 | 136.0 | 330.0 |
| 9 | 2035-11-09 | 102 | 175 | 29.0 | 28 | 62 | 178.0 | 8 | 10.25 | 140.0 | 347.0 |
| 10 | 2036-11-09 | 108 | 180 | 32.0 | 27 | 62 | 189.0 | 8 | 10.0 | 143.0 | 364.0 |

P10 growth is 4.90%, 1.20 points above terminal `g`.

### Income statement

| P | Revenue | Op. margin | EBIT | Interest | Tax | NI | SBC |
|---|---:|---:|---:|---:|---:|---:|---:|
| 1 | 110.0 | 8.57% | 9.4 | 2.4 | 1.5 | 5.5 | 13.2 |
| 2 | 140.0 | 8.22% | 11.5 | 3.6 | 1.7 | 6.2 | 11.2 |
| 3 | 170.0 | 13.21% | 22.5 | 4.8 | 3.7 | 14.0 | 10.2 |
| 4 | 205.0 | 18.41% | 37.7 | 5.3 | 6.8 | 25.7 | 10.3 |
| 5 | 240.0 | 22.12% | 53.1 | 5.5 | 10.0 | 37.6 | 9.6 |
| 6 | 275.0 | 25.19% | 69.3 | 5.6 | 13.4 | 50.3 | 9.6 |
| 7 | 305.0 | 27.10% | 82.7 | 5.5 | 16.2 | 61.0 | 9.2 |
| 8 | 330.0 | 28.10% | 92.7 | 5.5 | 18.3 | 68.9 | 8.3 |
| 9 | 347.0 | 27.81% | 96.5 | 5.6 | 19.1 | 71.8 | 8.7 |
| 10 | 364.0 | 28.10% | 102.3 | 5.8 | 20.3 | 76.2 | 9.1 |

### Owner-cash bridge, balance sheet, and discounting

| P | NI | D&A | Capex | WC | Other | Net inv. | Net borrow | OCF pre-NB | Owner cash | Closing IC | Debt | DF | PV |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 5.5 | 18.0 | 90.0 | (4.0) | 2.0 | 70.0 | 18.3 | (64.5) | (46.1) | 218.2 | 57.2 | 1.092900 | (42.2) |
| 2 | 6.2 | 32.0 | 85.0 | (1.0) | 20.5 | 72.5 | 19.0 | (66.3) | (47.3) | 290.7 | 76.2 | 1.194430 | (39.6) |
| 3 | 14.0 | 42.0 | 70.0 | (0.5) | 3.0 | 30.5 | 8.0 | (16.5) | (8.5) | 321.2 | 84.2 | 1.305393 | (6.5) |
| 4 | 25.7 | 48.0 | 60.0 | 0.4 | 3.0 | 15.4 | 4.0 | 10.3 | 14.3 | 336.6 | 88.2 | 1.426664 | 10.0 |
| 5 | 37.6 | 52.0 | 55.0 | 0.4 | 3.0 | 6.4 | 1.7 | 31.3 | 32.9 | 342.9 | 89.9 | 1.559201 | 21.1 |
| 6 | 50.3 | 54.0 | 50.0 | 0.4 | 4.0 | 0.4 | 0.1 | 50.0 | 50.1 | 343.3 | 90.0 | 1.704051 | 29.4 |
| 7 | 61.0 | 54.0 | 50.0 | 0.3 | 4.0 | 0.3 | 0.1 | 60.7 | 60.7 | 343.6 | 90.0 | 1.862357 | 32.6 |
| 8 | 68.9 | 53.0 | 55.0 | 0.3 | 4.0 | 6.3 | 1.6 | 62.7 | 64.3 | 349.8 | 91.7 | 2.035370 | 31.6 |
| 9 | 71.8 | 52.0 | 60.0 | 0.2 | 5.0 | 13.2 | 3.5 | 58.6 | 62.1 | 363.0 | 95.1 | 2.224456 | 27.9 |
| 10 | 76.2 | 50.0 | 72.0 | 0.2 | 5.0 | 27.2 | 7.1 | 49.1 | 56.2 | 390.2 | 102.2 | 2.431108 | 23.1 |

Borrowing remains a policy capital-structure choice after P4, not required funding: owner cash before borrowing is positive. Thus SI investment is within internally generated cash even though the common `L` convention produces modest net borrowing.

### Partition tests

`Core majority` means Connectivity plus Space provides more than half of positive segment capital cash. O2 fails because SI remains at two material customers and the largest customer stays above 25%.

| P | Default | O1 tech | SI cust. / largest | SI capital cash | OCF pre-NB | OCF2 | Connectivity capital cash | Core majority | Internally funded | Pass |
|---|---:|---:|---|---:|---:|---:|---:|---:|---:|---:|
| 1 | 0 | 0 | 2 / 35% | (50.9) | (64.5) | 0 | 0.3 | 1 | 0 | 0 |
| 2 | 0 | 0 | 2 / 34% | (39.5) | (66.3) | 0 | 8.6 | 1 | 0 | 0 |
| 3 | 0 | 0 | 2 / 34% | (19.3) | (16.5) | 0 | 21.2 | 1 | 0 | 0 |
| 4 | 0 | 0 | 2 / 33% | (3.3) | 10.3 | 0 | 34.4 | 1 | 1 | 0 |
| 5 | 0 | 0 | 2 / 32% | 7.3 | 31.3 | 1 | 46.6 | 1 | 1 | **1** |
| 6 | 0 | 0 | 2 / 32% | 15.3 | 50.0 | 1 | 60.8 | 1 | 1 | **1** |
| 7 | 0 | 0 | 2 / 31% | 20.7 | 60.7 | 1 | 69.1 | 1 | 1 | **1** |
| 8 | 0 | 0 | 2 / 31% | 22.2 | 62.7 | 1 | 72.8 | 1 | 1 | **1** |
| 9 | 0 | 0 | 2 / 30% | 21.4 | 58.6 | 1 | 71.9 | 1 | 1 | **1** |
| 10 | 0 | 0 | 2 / 30% | 17.8 | 49.1 | 1 | 69.8 | 1 | 1 | **1** |

### Terminal and valuation

| Item | Amount |
|---|---:|
| Terminal revenue | 377.5 |
| Operating margin | 28.10% |
| D&A / capex | 51.9 / 74.7 |
| WC / other reinvestment | 0.1 / 5.2 |
| Net investment / borrowing | 28.2 / 7.4 |
| Owner cash | 58.1 |
| Reinvestment rate | 33.636% |
| Return on new capital | 11.000% |
| Balance-sheet operating return | 20.032% |
| Terminal value | 1,039.0 |
| PV explicit / terminal | 87.5 / 427.4 |
| Equity value | 582.2 |
| Per share | **$40.91** |

The 11% new-capital return is 1.71 points above `r`, supported by the structural safety/government trust moat and installed aviation/government demand. Time-boxed contracts and authorizations receive no separate perpetual premium.

# O4 — Capital trap

**Summary.** Revenue grows but SI prices, utilization, and returns deteriorate while investment continues. Consolidated owner cash before borrowing remains negative throughout P10. The unfloored value is **negative $14.00/share**; the reported value is **$0**. Net borrowing set to zero also produces $0 after the common-equity floor.

### Drivers and segment revenue

| P | End | Launches | $m/launch | Space rev. | Subs. m | ARPU | Connectivity rev. | Avg. GW | $bn/GW | SI rev. | Total rev. |
|---|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2027-11-09 | 48 | 135 | 7.5 | 18 | 70 | 28.0 | 5 | 14.0 | 94.5 | 130.0 |
| 2 | 2028-11-09 | 50 | 138 | 9.0 | 20 | 67 | 40.0 | 10 | 11.0 | 141.0 | 190.0 |
| 3 | 2029-11-09 | 52 | 140 | 11.0 | 22 | 64 | 52.0 | 16 | 8.5 | 182.0 | 245.0 |
| 4 | 2030-11-09 | 55 | 142 | 13.0 | 23 | 62 | 64.0 | 21 | 7.0 | 213.0 | 290.0 |
| 5 | 2031-11-09 | 58 | 145 | 15.0 | 24 | 60 | 74.0 | 25 | 6.5 | 236.0 | 325.0 |
| 6 | 2032-11-09 | 62 | 148 | 17.0 | 24 | 59 | 82.0 | 28 | 6.0 | 251.0 | 350.0 |
| 7 | 2033-11-09 | 66 | 150 | 19.0 | 23 | 58 | 88.0 | 30 | 5.5 | 258.0 | 365.0 |
| 8 | 2034-11-09 | 70 | 152 | 21.0 | 22 | 57 | 92.0 | 31 | 5.2 | 262.0 | 375.0 |
| 9 | 2035-11-09 | 74 | 155 | 23.0 | 20 | 56 | 94.0 | 31 | 5.1 | 265.0 | 382.0 |
| 10 | 2036-11-09 | 78 | 158 | 25.0 | 18 | 55 | 96.0 | 30 | 5.0 | 266.0 | 387.0 |

### Income statement

| P | Revenue | Op. margin | EBIT | Interest | Tax | NI | SBC |
|---|---:|---:|---:|---:|---:|---:|---:|
| 1 | 130.0 | 10.60% | 13.8 | 2.4 | 2.4 | 8.9 | 15.6 |
| 2 | 190.0 | 12.72% | 24.2 | 4.7 | 4.1 | 15.4 | 19.0 |
| 3 | 245.0 | 10.49% | 25.7 | 6.9 | 3.9 | 14.8 | 22.1 |
| 4 | 290.0 | 8.44% | 24.5 | 8.5 | 3.4 | 12.7 | 23.2 |
| 5 | 325.0 | 7.06% | 22.9 | 9.6 | 2.8 | 10.6 | 22.8 |
| 6 | 350.0 | 5.69% | 19.9 | 10.4 | 2.0 | 7.5 | 21.0 |
| 7 | 365.0 | 4.79% | 17.5 | 10.8 | 1.4 | 5.3 | 18.3 |
| 8 | 375.0 | 4.05% | 15.2 | 11.1 | 0.9 | 3.2 | 16.9 |
| 9 | 382.0 | 3.23% | 12.3 | 11.2 | 0.2 | 0.9 | 15.3 |
| 10 | 387.0 | 3.09% | 12.0 | 11.3 | 0.1 | 0.5 | 15.5 |

### Owner-cash bridge, balance sheet, and discounting

| P | NI | D&A | Capex | WC | Other | Net inv. | Net borrow | OCF pre-NB | Owner cash | Closing IC | Debt | DF | PV |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 8.9 | 22.0 | 160.0 | (5.0) | 2.0 | 135.0 | 35.4 | (126.1) | (90.7) | 283.2 | 74.2 | 1.092900 | (83.0) |
| 2 | 15.4 | 45.0 | 165.0 | (1.5) | 20.5 | 139.0 | 36.4 | (123.6) | (87.2) | 422.2 | 110.6 | 1.194430 | (73.0) |
| 3 | 14.8 | 65.0 | 150.0 | (0.5) | 10.0 | 94.5 | 24.8 | (79.7) | (54.9) | 516.7 | 135.4 | 1.305393 | (42.0) |
| 4 | 12.7 | 78.0 | 135.0 | 0.5 | 15.0 | 72.5 | 19.0 | (59.8) | (40.8) | 589.2 | 154.4 | 1.426664 | (28.6) |
| 5 | 10.6 | 88.0 | 120.0 | 0.4 | 20.0 | 52.4 | 13.7 | (41.8) | (28.1) | 641.5 | 168.1 | 1.559201 | (18.0) |
| 6 | 7.5 | 95.0 | 110.0 | 0.3 | 20.0 | 35.3 | 9.2 | (27.7) | (18.5) | 676.8 | 177.3 | 1.704051 | (10.9) |
| 7 | 5.3 | 98.0 | 100.0 | 0.2 | 15.0 | 17.2 | 4.5 | (11.9) | (7.4) | 693.9 | 181.8 | 1.862357 | (4.0) |
| 8 | 3.2 | 96.0 | 92.0 | 0.1 | 12.0 | 8.1 | 2.1 | (4.9) | (2.7) | 702.0 | 184.0 | 2.035370 | (1.3) |
| 9 | 0.9 | 90.0 | 85.0 | 0.1 | 9.0 | 4.1 | 1.1 | (3.2) | (2.1) | 706.1 | 185.0 | 2.224456 | (1.0) |
| 10 | 0.5 | 80.0 | 76.0 | 0.1 | 7.0 | 3.1 | 0.8 | (2.5) | (1.7) | 709.2 | 185.8 | 2.431108 | (0.7) |

### Partition tests

| P | Default | O1 tech | O2 customer test | SI capital cash | SI2 | OCF pre-NB | OCF2 | O3 cash test | Residual pass |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 0 | 0 | 0 | (107.9) | 0 | (126.1) | 0 | 0 | 0 |
| 2 | 0 | 0 | 0 | (89.2) | 0 | (123.6) | 0 | 0 | 0 |
| 3 | 0 | 0 | 0 | (65.4) | 0 | (79.7) | 0 | 0 | 0 |
| 4 | 0 | 0 | 0 | (49.1) | 0 | (59.8) | 0 | 0 | 0 |
| 5 | 0 | 0 | 0 | (34.4) | 0 | (41.8) | 0 | 0 | 0 |
| 6 | 0 | 0 | 0 | (26.5) | 0 | (27.7) | 0 | 0 | 0 |
| 7 | 0 | 0 | 0 | (19.1) | 0 | (11.9) | 0 | 0 | 0 |
| 8 | 0 | 0 | 0 | (16.9) | 0 | (4.9) | 0 | 0 | 0 |
| 9 | 0 | 0 | 0 | (18.3) | 0 | (3.2) | 0 | 0 | 0 |
| 10 | 0 | 0 | 0 | (18.1) | 0 | (2.5) | 0 | 0 | **1** |

### Terminal and valuation

| Item | Amount |
|---|---:|
| Terminal growth | 1.0% |
| Revenue / operating margin | 390.9 / 3.09% |
| D&A / capex | 80.8 / 75.6 |
| Net investment / borrowing | 1.9 / 0.5 |
| Owner cash | (0.8) |
| Return on new capital | 5.0% |
| Balance-sheet operating return | 1.34% |
| Terminal value | (10.0) |
| PV explicit / terminal | (262.5) / (4.1) |
| Plus excess assets | 67.4 |
| Unfloored equity value | (199.2) |
| Unfloored per share | **$(14.00)** |
| Reported per share after floor | **$0.00** |

# O5 — Restructuring

**Summary.** Investment and commitments continue through P2, operations contract sharply in P3, and a qualifying creditor-control event occurs at the P3 end. Common recovery is zero. Pre-event owner contributions exceed excess assets, producing an unfloored **negative $13.32/share** and a reported value of **$0**. Net borrowing set to zero also produces $0.

### Pre-event operating schedule

| P | End | Revenue | Op. margin | EBIT | Interest | NI | D&A | Capex | WC | Other | Net borrowing | Owner cash | PV |
|---|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2027-11-09 | 119.0 | (0.90%) | (1.1) | 2.4 | (3.5) | 22.0 | 170.0 | (4.0) | 2.0 | 38.3 | (111.3) | (101.8) |
| 2 | 2028-11-09 | 153.5 | (11.79%) | (18.1) | 4.9 | (23.0) | 45.0 | 160.0 | 2.0 | 20.5 | 36.0 | (124.4) | (104.2) |
| 3 | 2029-11-09 | 59.5 | (24.20%) | (14.4) | 7.1 | (21.5) | 30.0 | 80.0 | 1.0 | 10.0 | 16.0 | (66.5) | (50.9) |
| 4–10 | 2030–2036 | Creditor-controlled; common operating cash and recovery modeled at zero | — | — | — | — | — | — | — | — | — | — | — |

### Partition tests and recovery

| P | Default/creditor event | O1–O3 tests | O5 pass | Common recovery |
|---|---:|---:|---:|---:|
| 1 | 0 | 0 | 0 | — |
| 2 | 0 | 0 | 0 | — |
| 3 | 1 | 0 | **1** | 0 |
| 4–10 | 1 | superseded | **1** | 0 |

| Valuation item | Amount |
|---|---:|
| PV of pre-event owner cash | (256.9) |
| Common recovery PV | — |
| Excess assets | 67.4 |
| Unfloored equity | (189.5) |
| Unfloored per share | **$(13.32)** |
| Reported value | **$0.00** |

## Terminal, financing, and rate sensitivities

“P7 ratios” holds the P7 operating margin, D&A/revenue, capex/revenue, and other-reinvestment/revenue into the terminal calculation rather than the faded P10 ratios.

| Outcome | Base | No new borrowing | `r−100bp` | `r+100bp` | P7 ratios held | Unfloored base |
|---|---:|---:|---:|---:|---:|---:|
| O1 Orbital platform | **189.01** | 170.22 | 246.66 | 149.60 | 146.49 | 189.01 |
| O2 Terrestrial platform | **87.07** | 73.37 | 111.61 | 70.17 | 100.37 | 87.07 |
| O3 Connectivity core | **40.91** | 36.10 | 51.74 | 33.43 | 50.06 | 40.91 |
| O4 Capital trap | **0.00** | 0.00 | 0.00 | 0.00 | 0.00 | (14.00) |
| O5 Restructuring | **0.00** | 0.00 | 0.00 | 0.00 | n/a | (13.32) |

The large O1/O2 terminal contribution is a material limitation: approximately 87% and 78% of their pre-excess-asset equity value, respectively, comes from terminal value. O3’s share is approximately 83%. The rate and pre-fade sensitivities expose that dependence.

No new primary evidence contradicted the weigh-stage outcome definitions or probabilities. The zero values in O4/O5 are valuation results and therefore do not change their probabilities.

## Change log

| Finding | ID | Probability before → after | Value before → after |
|---|---|---:|---:|
| M1 | O1 | 18% → 18% | not previously modeled → $189.01 |
| M2 | O2 | 37% → 37% | not previously modeled → $87.07 |
| M3 | O3 | 26% → 26% | not previously modeled → $40.91 |
| M4 | O4 | 15% → 15% | not previously modeled → $0.00; unfloored $(14.00) |
| M5 | O5 | 4% → 4% | not previously modeled → $0.00; unfloored $(13.32) |

### Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | Orbital platform | 18% | **$189.01** |
| O2 | Terrestrial platform | 37% | **$87.07** |
| O3 | Connectivity core | 26% | **$40.91** |
| O4 | Capital trap | 15% | **$0.00** |
| O5 | Restructuring | 4% | **$0.00** |
|  | **Probability-weighted scenario value** | **100%** | **$76.88** |