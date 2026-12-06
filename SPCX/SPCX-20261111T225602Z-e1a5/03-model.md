Constants — `r = 0.0498 + 0.0441 = 0.0939` (9.39%): 4.98% U.S. Treasury nominal 10-year par yield observed November 10, 2026, [Treasury Daily Par Yield Curve](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value=2026&type=daily_treasury_yield_curve), row 11/10/2026; plus 4.41% Damodaran implied U.S. ERP, trailing 12 months with adjusted payout, November 1, 2026, [Damodaran Online](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm), “Equity Risk Premiums”; valuation date November 11, 2026, 5:10 p.m. CST; diluted shares 14.114063709 billion; excess assets $67.378 billion; `L = $38.989bn debt / $121.051bn invested capital = 32.20873847%`; schedules are USD billions except per-share values and stated operating units. Sources retrieved November 11, 2026, approximately 5:40 p.m. CST.

# SPCX — Model stage

## Valuation result

The probability-weighted scenario value is **$41.34 per Class A share**. This is a scenario value, not a statistical expectation or a market-price comparison.

| ID | Outcome | Probability | Per-share value | Weighted contribution | Value with net borrowing zero |
|---|---|---:|---:|---:|---:|
| O1 | Integrated flywheel | 0.28 | **$91.10** | $25.51 | $86.36 |
| O2 | Compute pivot | 0.17 | **$54.10** | 9.20 | 50.67 |
| O3 | Connectivity anchor | 0.30 | **$22.10** | 6.63 | 20.65 |
| O4 | Capital overbuild | 0.20 | **$0.00** | — | $0.00 |
| O5 | Balance-sheet break | 0.05 | **$0.00** | — | $0.00 |
| **Total** |  | **1.00** | **$41.34** | **$41.34** |  |

O4’s unfloored value is **$(2.04) per share**, versus $(4.64) with no net borrowing. O5’s unfloored value is **$(4.53)**, versus $(6.47) with no net borrowing. The common-equity floor therefore binds in both.

## Evidence and calculation basis

“Fact” denotes a filed or company-reported amount, “derived” a reproduced calculation, and “judgment” a model choice.

Primary sources used here:

- **S1:** Space Exploration Technologies Corp., [June 11, 2026 final prospectus](https://www.sec.gov/Archives/edgar/data/1181412/000162828026042639/spaceexplorationtechnologi.htm), cover; audited financial statements and Notes 2, 8, 11, 14, 19; Business and MD&A; retrieved November 11, 2026. This supplies the 2023–2025 recast history, customer contracts and historical operating ratios.
- **S2:** SpaceX, [Form 10-Q for September 30, 2026](https://www.sec.gov/Archives/edgar/data/1181412/000162828026066880/spcx-20260930.htm), pp. 4–10; Notes 3, 5–9, 15–16, 18 and 20; MD&A; retrieved November 11, 2026. This supplies the latest statements, debt, taxes, backlog, commitments, customer concentration and Cursor accounting.
- **S3:** SpaceX, [Q3 2026 earnings release, Exhibit 99.1](https://www.sec.gov/Archives/edgar/data/1181412/000162828026066482/spaceexplorationtechnologi.htm), segment financial tables and cash-flow information; retrieved November 11, 2026.
- **S4:** SpaceX, [Third Quarter 2026 Webcast Transcript](https://s21.q4cdn.com/184289198/files/content_files/SpaceX-Third-Quarter-2026-Webcast-Transcript.pdf), October 20, 2026, pp. 2, 6–12; retrieved November 11, 2026. This supplies current guidance and management targets.
- **S5:** SpaceX, [October 24, 2026 Form 8-K](https://www.sec.gov/Archives/edgar/data/1181412/000110465926118614/tm2628247d1_8k.htm), Item 8.01; retrieved November 11, 2026. This supplies the contemplated Apollo GPU finance lease.
- **S6:** SpaceX, [Q2 2026 earnings release](https://www.sec.gov/Archives/edgar/data/1181412/000162828026052515/earningsreleaseq22608042.htm), pp. 1–9; retrieved November 11, 2026. This supplies the Q2 gross-margin reference used in Q4 guidance.
- **S7:** Federal Reserve, [September 2026 Summary of Economic Projections](https://www.federalreserve.gov/monetarypolicy/fomcprojtabl20260916.htm), Table 1, longer-run real GDP and PCE medians; retrieved November 11, 2026.

The complete decimal-arithmetic reproduction is in [03-model-dcf.ps1](C:/Users/Dylan/projects/company-reports/SPCX/SPCX-20261111T225602Z-e1a5/workings/03-model-dcf.ps1). It begins with a `10 / 4 = 2.5` decimal control and constructs every discount factor by repeated decimal multiplication.

## Rate, opening balance sheet and financing

### Equity hurdle rate

\[
r=0.0498+0.0441=\mathbf{0.0939}
\]

No company-specific premium, debt spread, market quote, analyst target or valuation output enters `r`. **[Derived]**

### Operating invested capital and leverage

At September 30, 2026:

\[
\begin{aligned}
\text{Operating long-lived assets}
 &=89.483+1.040+6.354+48.423\\
 &=145.300\\
\text{Operating current/other assets}
 &=4.772+2.891+3.457+3.064\\
 &=14.184\\
\text{Operating liabilities}
 &=13.259+10.784+6.736+5.997+1.657\\
 &=38.433\\
\text{Invested capital}
 &=145.300+14.184-38.433\\
 &=\mathbf{121.051}
\end{aligned}
\]

The $3.064 billion of other operating assets excludes $2.092 billion restricted cash and $0.653 billion of separately valued affiliate investments. Goodwill and acquired intangibles remain in invested capital because the outcomes retain the acquired operations. **[Derived from S2 balance sheet and Notes 5–7, 20]**

Debt is $38.006 billion principal plus $0.983 billion of finance-lease obligations:

\[
L=\frac{38.989}{121.051}
=\mathbf{32.20873847\%}.
\]

Every going-concern outcome uses this lender share. Apollo’s contemplated $40 billion lease demonstrates prospective asset financing but does not establish a different sustainable lender share: pricing, definitive documentation and delivered tranches were still pending. O5 uses `L` through period 2 and zero new borrowing in period 3 when ordinary refinancing closes. **[Fact/derived—S2 Note 9; S5 Item 8.01]**

Interest is charged on opening debt at 6.75% in period 1, 6.50% in period 2 and 6.25% thereafter. The evidence is Q3 annualized interest expense of $2.700 billion, 6.93% of opening debt, and the notes’ 6.072% effective rate. O5 rises to 9% and 12% in periods 2 and 3. **[Derived/judgment—S2 statements and Note 9]**

Net borrowing is always:

\[
L(\text{capex}-\text{D\&A}+\text{WC investment}
+\text{other reinvestment}).
\]

Negative net investment repays debt in the same proportion. Existing debt is assumed sustainably refinanced; acquisitions and dividends are not separate forecast items.

## Assumption register

| Assumption | Definition, units and period | Value and outcomes | Evidence | Uncertainty |
|---|---|---|---|---|
| Terminal growth | Nominal perpetual revenue growth after period 10 | 3.5%, O1–O4 | S7 reports 2.0% longer-run real GDP and 2.0% PCE inflation medians. | **Judgment:** 3.5% is below their approximate nominal sum. |
| Space revenue | Customer launches × revenue per launch + other/development revenue | Outcome schedules below | Q3 had 12 customer launches and $1.130bn launch-service revenue; 9M26 had 29 and $2.108bn. S3. | Mission mix makes revenue per launch noisy. |
| Connectivity revenue | Average subscribers × monthly ARPU × 12 + enterprise/government | Outcome schedules | September subscribers 13.6m and Q3 ARPU $69; 9M26 Connectivity revenue $12.796bn. S2/S3. | Capacity, geographic mix and terrestrial competition constrain extrapolation. |
| SI revenue | Average deployed GW × annual revenue/GW + applications, advertising and software | Outcome schedules | Q3 ended with 1.7 GW; management cited pricing slightly above $50bn per GW-year and 2.5–3 GW at year-end. S4 pp. 6–7. | Current pricing is short-duration and management-reported, not a demonstrated terminal unit economy. |
| Segment margins | GAAP operating margins, including recurring and acquisition SBC | Outcome schedules | TTM margins were approximately (40.6%) Space, 40.5% Connectivity and (46.1%) SI; Q3 SI was positive only after a rapid compute ramp. S2/S3. | Largest valuation uncertainty after revenue. |
| SBC | Memo amount already included in operating expense and net income | 6%–8% of revenue initially, fading to 2% in going-concern terminal years | TTM SBC was $4.736bn; $23.376bn of Cursor post-acquisition awards was expected over about 2.8 years. S2 Note 20. | Award forfeitures and new grants are unknown. SBC is never added back. |
| Capex | Cash purchases of PP&E as a percentage of revenue | Detailed below; period 1 ranges from 58% to 97% | Capex/revenue was 42.5%, 79.7%, 111.1% in 2023–2025, 171.5% TTM and 134.4% at the Q3 run rate. S1–S3. | No maintenance/growth split is disclosed. |
| D&A | D&A expense as a percentage of revenue | Detailed below | 25.4%, 27.3%, 35.9% in 2023–2025, 33.9% TTM and 25.0% in Q3. S1–S3. | Deployment timing creates a lag behind capex. |
| Working capital | Increase in operating working capital; negative means a cash source | Initially (5%) to (2%), fading to +1% | Historical cash sources were $2.006bn, $1.673bn, $2.089bn in 2023–2025 and $2.009bn TTM, principally deferred revenue. S1/S2 cash-flow statements. | Advance payments cannot finance mature growth indefinitely. |
| Other reinvestment | Spectrum/intangible and similar cash investment not in capex | Explicit annual amounts; zero terminal except O4 at 1% of revenue | TTM intangible payments were $0.866bn; unconditional obligations include spectrum. S2 Notes 6 and 16. | Timing of spectrum and other payments is not completely disclosed. |
| Taxes | Provision applied to positive pretax income | 0 initially, fading to 21% | S2 Note 15 retained a full U.S. valuation allowance except specified state assets and transferable credits. | NOL utilization and jurisdiction mix are not disclosed. |
| Excess assets | Assets added after discounting owner cash | $65.152bn excess liquidity + $1.573bn Bitcoin + $0.653bn affiliates = $67.378bn | S2 balance sheet and Notes 5–7. Minimum operating liquidity of $25bn is the Research-stage judgment. | Distributability and post-quarter use are unknown. |
| Shares | Fixed diluted economic count | 14.114063709bn, all outcomes | October 15 basic shares plus Q3 treasury-stock-method dilution. S2 cover and EPS note. | Per policy, no buyback accretion or future issuance is modeled; this omits possible dilution from spectrum consideration and future awards. |
| O5 common recovery | Common recovery at restructuring | $0 | Debt, finance leases, commitments and negative owner cash rank ahead of common; no asset appraisal supports a positive common recovery. | **Judgment:** absence of an appraisal prevents a more precise recovery. |

Interest income and investment fair-value changes are excluded from forecast income because their assets are separately valued. Owner cash shortfalls are funded by owners at `r`, without increasing the share count.

## Period 1

Period 1 runs from November 11, 2026 through November 11, 2027. The November 12–December 31 part of Q4 is 50/92 of the quarter.

### Guidance, run rate and modeled amounts

| Line | Company guidance | Latest-quarter annualized run rate, excluding identified one-offs | Period-1 target or signed contract | O1 | O2 | O3 | O4 | O5 |
|---|---|---:|---|---:|---:|---:|---:|---:|
| Revenue | Q1 2027 $33–$37bn; December 2026 ARR target $100bn | $58.300bn | Anthropic contract $15bn annualized through May 2029 but 90-day terminable; management target ≥13 GW by YE2027 | 198.640 | 181.640 | 107.540 | 121.200 | 88.000 |
| Operating margin | Q4 gross margin “consistent with Q2”; Q2 gross margin 55.27% | 27.55% normalized operating margin | No operating-margin target; current compute-payback claim under one year | 11.87% | 11.77% | 5.04% | 6.86% | (9.66%) |
| Capex | Q4 2026 $35–$40bn | $78.372bn | 13 GW target and contemplated $40bn Apollo lease | 119.184 | 105.351 | 75.278 | 109.080 | 85.008 |
| D&A | None | $14.576bn | No D&A target | 49.660 | 45.410 | 26.885 | 30.300 | 22.000 |
| Tax rate | None | 1.77% normalized | Full U.S. valuation allowance remains | 0% | 0% | 0% | 0% | 0% |

The normalized Q3 operating margin is:

\[
(2.791+1.217+0.008)/14.575=27.55\%.
\]

The normalized tax rate removes the $449 million provisional tax benefit and investment income:

\[
0.059/(4.016-0.675)=1.77\%.
\]

### Period-1 assembly

| ID | Total revenue | Remaining Q4 revenue | Q1 2027 | Apr. 1–Nov. 11 revenue | Total capex | Remaining Q4 capex | Later-2027 capex | Total D&A | Remaining Q4 D&A | Later-2027 D&A |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| O1 | 198.640 | 10.600 | 35.000 | 153.040 | 119.184 | 20.380 | 98.804 | 49.660 | 1.980 | 47.680 |
| O2 | 181.640 | 10.600 | 35.000 | 136.040 | 105.351 | 20.380 | 84.971 | 45.410 | 1.980 | 43.430 |
| O3 | 107.540 | 10.600 | 33.000 | 63.940 | 75.278 | 20.380 | 54.898 | 26.885 | 1.980 | 24.905 |
| O4 | 121.200 | 10.600 | 33.000 | 77.600 | 109.080 | 20.380 | 88.700 | 30.300 | 1.980 | 28.320 |
| O5 | 88.000 | 9.000 | 30.000 | 49.000 | 85.008 | 20.380 | 64.628 | 22.000 | 1.980 | 20.020 |

Remaining-Q4 capex is the $37.5 billion guidance midpoint × 50/92. Remaining-Q4 D&A is the Q3 run rate × 50/92. Revenue is an explicit judgment because management gave a December exit run rate rather than quarterly revenue guidance.

O1/O2 revenue is more than 10% above both the Q3 run rate and annualized Q1 guidance because these outcomes assume average period-1 compute of 6.2/5.6 GW on the way to management’s 13 GW year-end target. They remain far below management’s $500 billion–$1 trillion December 2027 ARR statement.

O3 and O4 retain only 3–4 average GW because their mechanisms include repricing, curtailed growth or poor utilization. O5 assumes Q1 revenue below guidance following a major customer termination or repricing.

O1/O2/O4/O5 capex is more than 10% above the Q3 annualized run rate because S2 reports $37.840 billion of commitments, S4 targets 13 GW, and S5 contemplates another $40 billion of financed equipment. O3 is within 4% of the run rate and subsequently curtails SI procurement.

D&A is above the Q3 run rate in every path because 2026–2027 deployments enter service after the latest quarter. Operating margins are below the normalized Q3 margin because acquisition SBC remains an expense, full-year capacity includes ramp periods, and the favorable Q3 compute mix is not treated as a full-period result.

Cash flows from September 30 through November 11 are already past at the valuation date and are not counted as future receipts. No November 11 balance sheet exists; debt, invested capital and excess assets therefore remain at their September 30 reported amounts. The unobserved interim net cash movement is assumed absorbed by the $25 billion operating-liquidity reserve. This is a material limitation.

# Outcome schedules

Driver notation is:

- Space: `customer launches @ $bn/launch + other revenue`.
- Connectivity: `average subscribers in millions @ monthly ARPU + enterprise revenue`.
- SI: `average GW @ $bn/GW-year + applications/advertising/software`.

## O1 — Integrated flywheel

Starship, V3/Mobile and compute scale together. SI pricing fades from $25bn to $7.5bn per average GW-year while capacity rises from 6.2 to 50 GW. Revenue reaches $565 billion; period-10 no-borrow owner-cash margin is 17.99%, essentially the Weigh-stage 18%.

### Drivers and revenue

| P / end date | Space driver | Connectivity driver | SI driver | Space rev. | Conn. rev. | SI rev. | Total rev. | Space / Conn. / SI op. margins |
|---|---|---|---|---:|---:|---:|---:|---|
| 1 / 2027-11-11 | 45 @ .080 + 2.000 | 18 @ $65 + 14.000 | 6.2 @ 25 + 10.000 | 5.600 | 28.040 | 165.000 | 198.640 | (15%) / 40% / 8% |
| 2 / 2028-11-11 | 50 @ .082 + 2.800 | 27 @ 63 + 22.000 | 13 @ 20 + 20.000 | 6.900 | 42.412 | 280.000 | 329.312 | (10%) / 40% / 17% |
| 3 / 2029-11-11 | 55 @ .084 + 3.600 | 38 @ 61 + 32.000 | 20 @ 16 + 30.000 | 8.220 | 59.816 | 350.000 | 418.036 | 0% / 41% / 20% |
| 4 / 2030-11-11 | 60 @ .086 + 4.400 | 50 @ 59 + 43.000 | 27 @ 13 + 40.000 | 9.560 | 78.400 | 391.000 | 478.960 | 5% / 42% / 22% |
| 5 / 2031-11-11 | 65 @ .088 + 5.200 | 62 @ 58 + 51.848 | 33 @ 11 + 31.000 | 10.920 | 95.000 | 394.000 | 499.920 | 10% / 43% / 23% |
| 6 / 2032-11-11 | 70 @ .090 + 6.000 | 73 @ 57 + 60.068 | 38 @ 9.5 + 31.700 | 12.300 | 110.000 | 392.700 | 515.000 | 14% / 44% / 23.5% |
| 7 / 2033-11-11 | 74 @ .090 + 6.340 | 82 @ 56 + 66.896 | 42 @ 8.5 + 36.000 | 13.000 | 122.000 | 393.000 | 528.000 | 17% / 44% / 23.7% |
| 8 / 2034-11-11 | 77 @ .090 + 6.870 | 89 @ 55 + 73.260 | 45 @ 8.0 + 34.200 | 13.800 | 132.000 | 394.200 | 540.000 | 19% / 44% / 23.7% |
| 9 / 2035-11-11 | 79 @ .090 + 7.190 | 95 @ 55 + 77.300 | 48 @ 7.5 + 32.700 | 14.300 | 140.000 | 392.700 | 547.000 | 20% / 44% / 23.7% |
| 10 / 2036-11-11 | 80 @ .090 + 7.800 | 100 @ 55 + 84.000 | 50 @ 7.5 + 25.000 | 15.000 | 150.000 | 400.000 | 565.000 | 20% / 44% / 23.7% |

### Income and owner cash

| P | Operating income | Interest | Pretax | Tax | NI common | SBC memo | D&A | Capex | WC investment | Other reinvest. | Net borrowing | Owner cash |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 23.576 | 2.632 | 20.944 | — | 20.944 | 11.918 | 49.660 | 119.184 | (9.932) | 2.000 | 19.838 | (20.810) |
| 2 | 63.875 | 3.824 | 60.051 | 3.003 | 57.048 | 14.819 | 92.207 | 148.190 | (9.879) | 8.000 | 17.426 | 20.371 |
| 3 | 94.525 | 4.766 | 89.759 | 8.976 | 80.783 | 14.631 | 112.870 | 133.772 | (4.180) | 3.000 | 6.352 | 67.413 |
| 4 | 119.426 | 5.163 | 114.263 | 17.139 | 97.124 | 14.369 | 114.950 | 119.740 | — | 1.000 | 1.865 | 93.199 |
| 5 | 132.562 | 5.279 | 127.283 | 22.911 | 104.372 | 12.498 | 104.983 | 104.983 | 2.500 | .500 | .966 | 102.338 |
| 6 | 142.407 | 5.340 | 137.067 | 27.413 | 109.653 | 11.330 | 92.700 | 97.850 | 3.605 | .200 | 2.884 | 103.583 |
| 7 | 149.031 | 5.520 | 143.511 | 30.137 | 113.374 | 10.560 | 84.480 | 92.400 | 4.224 | — | 3.911 | 105.141 |
| 8 | 154.127 | 5.764 | 148.363 | 31.156 | 117.207 | 10.800 | 75.600 | 89.100 | 4.860 | — | 5.914 | 104.760 |
| 9 | 157.530 | 6.134 | 151.396 | 31.793 | 119.603 | 10.940 | 71.110 | 84.785 | 5.470 | — | 6.166 | 106.624 |
| 10 | 163.800 | 6.519 | 157.281 | 33.029 | 124.252 | 11.300 | 67.800 | 84.750 | 5.650 | — | 7.279 | 108.931 |

Period-10 bridge:

\[
124.252+67.800-84.750-5.650-0+7.279
=\mathbf{108.931}.
\]

### Operating balance sheet and discounting

| P | Opening IC | Net investment | Closing IC | Opening debt | Net borrowing | Closing debt | Closing equity IC | Discount factor | PV owner cash |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 121.051 | 61.592 | 182.643 | 38.989 | 19.838 | 58.827 | 123.816 | 1.093900 | (19.023) |
| 2 | 182.643 | 54.104 | 236.747 | 58.827 | 17.426 | 76.253 | 160.494 | 1.196617 | 17.024 |
| 3 | 236.747 | 19.721 | 256.468 | 76.253 | 6.352 | 82.605 | 173.863 | 1.308980 | 51.501 |
| 4 | 256.468 | 5.790 | 262.258 | 82.605 | 1.865 | 84.470 | 177.788 | 1.431893 | 65.088 |
| 5 | 262.258 | 3.000 | 265.257 | 84.470 | .966 | 85.436 | 179.821 | 1.566347 | 65.336 |
| 6 | 265.257 | 8.955 | 274.212 | 85.436 | 2.884 | 88.320 | 185.892 | 1.713428 | 60.454 |
| 7 | 274.212 | 12.144 | 286.356 | 88.320 | 3.911 | 92.232 | 194.125 | 1.874318 | 56.096 |
| 8 | 286.356 | 18.360 | 304.716 | 92.232 | 5.914 | 98.145 | 206.571 | 2.050317 | 51.095 |
| 9 | 304.716 | 19.145 | 323.861 | 98.145 | 6.166 | 104.312 | 219.550 | 2.242842 | 47.540 |
| 10 | 323.861 | 22.600 | 346.461 | 104.312 | 7.279 | 111.591 | 234.870 | 2.453444 | 44.399 |

## O2 — Compute pivot

Starship remains development-bound while terrestrial compute, Grok and Cursor absorb capital. SI revenue reaches $300 billion; period-10 no-borrow owner-cash margin is 13.99%, matching the Weigh-stage 14%.

### Drivers and revenue

| P / end date | Space driver | Connectivity driver | SI driver | Space rev. | Conn. rev. | SI rev. | Total rev. | Space / Conn. / SI op. margins |
|---|---|---|---|---:|---:|---:|---:|---|
| 1 / 2027-11-11 | 45 @ .080 + 1.600 | 17.5 @ $64 + 13.000 | 5.6 @ 25 + 10.000 | 5.200 | 26.440 | 150.000 | 181.640 | (18%) / 39% / 8% |
| 2 / 2028-11-11 | 48 @ .081 + 1.900 | 23 @ 61 + 17.000 | 12 @ 19 + 18.000 | 5.788 | 33.836 | 246.000 | 285.624 | (15%) / 39% / 16% |
| 3 / 2029-11-11 | 50 @ .082 + 2.100 | 30 @ 59 + 23.000 | 18 @ 15 + 25.000 | 6.200 | 44.240 | 295.000 | 345.440 | (10%) / 39% / 19% |
| 4 / 2030-11-11 | 52 @ .083 + 2.250 | 37 @ 57 + 29.000 | 24 @ 12 + 30.000 | 6.566 | 54.308 | 318.000 | 378.874 | (5%) / 38% / 21% |
| 5 / 2031-11-11 | 54 @ .084 + 2.400 | 43 @ 55 + 34.000 | 29 @ 10 + 11.000 | 6.936 | 62.380 | 301.000 | 370.316 | 0% / 37% / 22.5% |
| 6 / 2032-11-11 | 56 @ .085 + 2.500 | 48 @ 54 + 38.000 | 33 @ 8.5 + 8.636 | 7.260 | 69.104 | 289.136 | 365.500 | 0% / 36% / 23% |
| 7 / 2033-11-11 | 57 @ .085 + 2.600 | 52 @ 53 + 40.000 | 36 @ 7.5 + 17.483 | 7.445 | 73.072 | 287.483 | 368.000 | 0% / 34% / 23.2% |
| 8 / 2034-11-11 | 58 @ .085 + 2.700 | 55 @ 52 + 42.000 | 38 @ 7.0 + 22.050 | 7.630 | 76.320 | 288.050 | 372.000 | 0% / 32% / 23.3% |
| 9 / 2035-11-11 | 59 @ .085 + 2.800 | 58 @ 51 + 43.000 | 39 @ 6.7 + 27.389 | 7.815 | 78.496 | 288.689 | 375.000 | 0% / 31% / 23.4% |
| 10 / 2036-11-11 | 60 @ .085 + 2.900 | 60 @ 50 + 44.000 | 40 @ 6.5 + 40.000 | 8.000 | 80.000 | 300.000 | 388.000 | 0% / 30% / 23.4% |

### Income and owner cash

| P | Operating income | Interest | Pretax | Tax | NI common | SBC memo | D&A | Capex | WC investment | Other reinvest. | Net borrowing | Owner cash |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 21.376 | 2.632 | 18.744 | — | 18.744 | 10.898 | 45.410 | 105.351 | (9.082) | 2.000 | 17.025 | (17.090) |
| 2 | 51.688 | 3.641 | 48.047 | 2.402 | 45.645 | 12.853 | 77.118 | 125.675 | (8.569) | 7.000 | 15.134 | 13.791 |
| 3 | 72.684 | 4.447 | 68.237 | 6.824 | 61.413 | 12.090 | 89.814 | 110.541 | (3.454) | 2.000 | 6.207 | 48.348 |
| 4 | 87.089 | 4.835 | 82.254 | 12.338 | 69.916 | 11.366 | 87.141 | 94.719 | — | .500 | 2.602 | 64.440 |
| 5 | 90.806 | 4.997 | 85.808 | 15.445 | 70.363 | 9.258 | 74.063 | 77.766 | 1.852 | .200 | 1.854 | 66.462 |
| 6 | 91.379 | 5.113 | 86.266 | 17.253 | 69.012 | 8.041 | 62.135 | 65.790 | 2.559 | — | 2.001 | 64.800 |
| 7 | 91.541 | 5.238 | 86.302 | 18.123 | 68.179 | 7.360 | 55.200 | 58.880 | 2.944 | — | 2.134 | 63.688 |
| 8 | 91.538 | 5.372 | 86.166 | 18.095 | 68.071 | 7.440 | 48.360 | 55.800 | 3.348 | — | 3.475 | 60.758 |
| 9 | 91.887 | 5.589 | 86.298 | 18.123 | 68.176 | 7.500 | 45.000 | 54.375 | 3.750 | — | 4.227 | 59.278 |
| 10 | 94.200 | 5.853 | 88.347 | 18.553 | 69.794 | 7.760 | 42.680 | 54.320 | 3.880 | — | 4.999 | 59.273 |

Period-10 bridge:

\[
69.794+42.680-54.320-3.880-0+4.999
=\mathbf{59.273}.
\]

### Operating balance sheet and discounting

| P | Opening IC | Net investment | Closing IC | Opening debt | Net borrowing | Closing debt | Closing equity IC | Discount factor | PV owner cash |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 121.051 | 52.859 | 173.910 | 38.989 | 17.025 | 56.014 | 117.896 | 1.093900 | (15.623) |
| 2 | 173.910 | 46.987 | 220.898 | 56.014 | 15.134 | 71.148 | 149.749 | 1.196617 | 11.525 |
| 3 | 220.898 | 19.272 | 240.170 | 71.148 | 6.207 | 77.356 | 162.814 | 1.308980 | 36.936 |
| 4 | 240.170 | 8.077 | 248.247 | 77.356 | 2.602 | 79.957 | 168.290 | 1.431893 | 45.003 |
| 5 | 248.247 | 5.755 | 254.002 | 79.957 | 1.854 | 81.811 | 172.191 | 1.566347 | 42.431 |
| 6 | 254.002 | 6.214 | 260.215 | 81.811 | 2.001 | 83.812 | 176.403 | 1.713428 | 37.819 |
| 7 | 260.215 | 6.624 | 266.839 | 83.812 | 2.134 | 85.946 | 180.894 | 1.874318 | 33.979 |
| 8 | 266.839 | 10.788 | 277.627 | 85.946 | 3.475 | 89.420 | 188.207 | 2.050317 | 29.634 |
| 9 | 277.627 | 13.125 | 290.752 | 89.420 | 4.227 | 93.648 | 197.105 | 2.242842 | 26.430 |
| 10 | 290.752 | 15.520 | 306.272 | 93.648 | 4.999 | 98.646 | 207.626 | 2.453444 | 24.159 |

## O3 — Connectivity anchor

External compute economics normalize and SI procurement is curtailed. Connectivity remains the primary profit engine. Period-10 capex is 12%, rather than the Weigh-stage 9%, because 9% capex equal to 9% D&A plus 1% working-capital investment did not fund terminal growth. This is a reproduced calculation correction, not new evidence; probability remains 0.30.

### Drivers and revenue

| P / end date | Space driver | Connectivity driver | SI driver | Space rev. | Conn. rev. | SI rev. | Total rev. | Space / Conn. / SI op. margins |
|---|---|---|---|---:|---:|---:|---:|---|
| 1 / 2027-11-11 | 45 @ .080 + 1.900 | 18 @ $65 + 13.000 | 3 @ 22 + 9.000 | 5.500 | 27.040 | 75.000 | 107.540 | (20%) / 38% / (5%) |
| 2 / 2028-11-11 | 48 @ .082 + 2.400 | 27 @ 63 + 22.000 | 4 @ 12 + 10.000 | 6.336 | 42.412 | 58.000 | 106.748 | (15%) / 39% / (10%) |
| 3 / 2029-11-11 | 52 @ .084 + 2.900 | 38 @ 61 + 32.000 | 5 @ 7 + 10.000 | 7.268 | 59.816 | 45.000 | 112.084 | (10%) / 40% / (5%) |
| 4 / 2030-11-11 | 56 @ .086 + 3.400 | 48 @ 59 + 42.000 | 6 @ 4.5 + 10.000 | 8.216 | 75.984 | 37.000 | 121.200 | (5%) / 40% / 0% |
| 5 / 2031-11-11 | 60 @ .088 + 3.900 | 57 @ 58 + 50.000 | 7 @ 3.5 + 10.000 | 9.180 | 89.672 | 34.500 | 133.352 | 0% / 39% / 0% |
| 6 / 2032-11-11 | 63 @ .090 + 4.400 | 64 @ 57 + 57.000 | 7.5 @ 3.2 + 10.000 | 10.070 | 100.776 | 34.000 | 144.846 | 3% / 38% / 0% |
| 7 / 2033-11-11 | 65 @ .090 + 4.800 | 69 @ 56 + 62.000 | 8 @ 3 + 11.000 | 10.650 | 108.368 | 35.000 | 154.018 | 5% / 36% / 0% |
| 8 / 2034-11-11 | 67 @ .090 + 5.100 | 72 @ 55 + 66.000 | 8 @ 3 + 11.000 | 11.130 | 113.520 | 35.000 | 159.650 | 7% / 34% / 0% |
| 9 / 2035-11-11 | 69 @ .090 + 5.400 | 74 @ 55 + 68.000 | 8 @ 3 + 11.000 | 11.610 | 116.840 | 35.000 | 163.450 | 9% / 32% / 0% |
| 10 / 2036-11-11 | 70 @ .090 + 5.700 | 75 @ 55 + 70.500 | 8 @ 3 + 11.000 | 12.000 | 120.000 | 35.000 | 167.000 | 10% / 30.2% / 0% |

### Income and owner cash

| P | Operating income | Interest | Pretax | Tax | NI common | SBC memo | D&A | Capex | WC investment | Other reinvest. | Net borrowing | Owner cash |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 5.425 | 2.632 | 2.793 | — | 2.793 | 8.603 | 26.885 | 75.278 | (3.226) | 2.000 | 15.192 | (29.182) |
| 2 | 9.790 | 3.522 | 6.269 | — | 6.269 | 7.472 | 32.024 | 42.699 | — | 6.000 | 5.371 | (5.036) |
| 3 | 20.950 | 3.722 | 17.228 | .861 | 16.366 | 5.604 | 31.384 | 28.021 | 1.121 | 1.000 | (.400) | 17.208 |
| 4 | 29.983 | 3.697 | 26.286 | 2.629 | 23.657 | 4.848 | 29.088 | 21.816 | 1.212 | — | (1.952) | 27.765 |
| 5 | 34.972 | 3.575 | 31.397 | 4.710 | 26.688 | 4.001 | 25.337 | 18.669 | 1.334 | — | (1.718) | 30.304 |
| 6 | 38.597 | 3.468 | 35.129 | 6.323 | 28.806 | 3.621 | 21.727 | 17.382 | 1.448 | — | (.933) | 30.770 |
| 7 | 39.545 | 3.409 | 36.136 | 7.588 | 28.547 | 3.080 | 18.482 | 17.712 | 1.540 | — | .248 | 28.025 |
| 8 | 39.376 | 3.425 | 35.951 | 7.550 | 28.401 | 3.193 | 15.965 | 18.360 | 1.597 | — | 1.286 | 25.696 |
| 9 | 38.434 | 3.505 | 34.929 | 7.335 | 27.594 | 3.269 | 14.711 | 19.614 | 1.635 | — | 2.106 | 23.161 |
| 10 | 37.440 | 3.637 | 33.803 | 7.099 | 26.705 | 3.340 | 15.030 | 20.040 | 1.670 | — | 2.152 | 22.176 |

Period-10 bridge:

\[
26.705+15.030-20.040-1.670-0+2.152
=\mathbf{22.176}.
\]

Without borrowing, owner cash is $20.025 billion, or 11.99% of revenue.

### Operating balance sheet and discounting

| P | Opening IC | Net investment | Closing IC | Opening debt | Net borrowing | Closing debt | Closing equity IC | Discount factor | PV owner cash |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 121.051 | 47.167 | 168.218 | 38.989 | 15.192 | 54.181 | 114.037 | 1.093900 | (26.677) |
| 2 | 168.218 | 16.675 | 184.893 | 54.181 | 5.371 | 59.552 | 125.341 | 1.196617 | (4.208) |
| 3 | 184.893 | (1.242) | 183.651 | 59.552 | (.400) | 59.152 | 124.499 | 1.308980 | 13.146 |
| 4 | 183.651 | (6.060) | 177.591 | 59.152 | (1.952) | 57.200 | 120.391 | 1.431893 | 19.391 |
| 5 | 177.591 | (5.334) | 172.257 | 57.200 | (1.718) | 55.482 | 116.775 | 1.566347 | 19.347 |
| 6 | 172.257 | (2.897) | 169.360 | 55.482 | (.933) | 54.549 | 114.811 | 1.713428 | 17.958 |
| 7 | 169.360 | .770 | 170.130 | 54.549 | .248 | 54.797 | 115.333 | 1.874318 | 14.952 |
| 8 | 170.130 | 3.991 | 174.121 | 54.797 | 1.286 | 56.082 | 118.039 | 2.050317 | 12.533 |
| 9 | 174.121 | 6.538 | 180.659 | 56.082 | 2.106 | 58.188 | 122.471 | 2.242842 | 10.327 |
| 10 | 180.659 | 6.680 | 187.339 | 58.188 | 2.152 | 60.340 | 127.000 | 2.453444 | 9.039 |

## O4 — Capital overbuild

Compute prices fall and SI utilization underperforms, but management continues investing. Financing prevents a formal restructuring, while negative owner cash leaves common equity without positive present value. The period-10 no-borrow owner-cash margin is (3.12%), consistent with the Weigh-stage (3%).

### Drivers and revenue

| P / end date | Space driver | Connectivity driver | SI driver | Space rev. | Conn. rev. | SI rev. | Total rev. | Space / Conn. / SI op. margins |
|---|---|---|---|---:|---:|---:|---:|---|
| 1 / 2027-11-11 | 45 @ .080 + 1.600 | 17.5 @ $64 + 12.560 | 4 @ 20 + 10.000 | 5.200 | 26.000 | 90.000 | 121.200 | (20%) / 36% / 0% |
| 2 / 2028-11-11 | 47 @ .081 + 1.800 | 22 @ 61 + 16.000 | 7 @ 15 + 15.000 | 5.607 | 32.104 | 120.000 | 157.711 | (20%) / 34% / 2% |
| 3 / 2029-11-11 | 49 @ .082 + 2.000 | 28 @ 58 + 21.000 | 10 @ 11 + 20.000 | 6.018 | 40.488 | 130.000 | 176.506 | (18%) / 32% / 3% |
| 4 / 2030-11-11 | 51 @ .083 + 2.200 | 34 @ 56 + 26.000 | 13 @ 8 + 20.000 | 6.433 | 48.848 | 124.000 | 179.281 | (15%) / 29% / 3% |
| 5 / 2031-11-11 | 53 @ .084 + 2.350 | 39 @ 54 + 30.000 | 16 @ 6 + 6.928 | 6.802 | 55.272 | 102.928 | 165.002 | (12%) / 26% / 2% |
| 6 / 2032-11-11 | 55 @ .085 + 2.450 | 43 @ 53 + 33.000 | 18 @ 5.5 + 0 | 7.125 | 60.348 | 99.000 | 166.473 | (10%) / 24% / 0% |
| 7 / 2033-11-11 | 56 @ .085 + 2.550 | 46 @ 52 + 35.000 | 19 @ 5 + 1.000 | 7.310 | 63.704 | 96.000 | 167.014 | (10%) / 22% / (1%) |
| 8 / 2034-11-11 | 57 @ .085 + 2.650 | 48 @ 51 + 37.000 | 20 @ 4.5 + 5.129 | 7.495 | 66.376 | 95.129 | 169.000 | (10%) / 21% / (2%) |
| 9 / 2035-11-11 | 59 @ .085 + 2.750 | 49 @ 50 + 39.000 | 20 @ 4.2 + 11.815 | 7.765 | 68.400 | 95.815 | 171.980 | (10%) / 20% / (2%) |
| 10 / 2036-11-11 | 60 @ .085 + 2.900 | 50 @ 50 + 40.000 | 20 @ 4 + 20.000 | 8.000 | 70.000 | 100.000 | 178.000 | (10%) / 20% / (2%) |

### Income and owner cash

| P | Operating income | Interest | Pretax | Tax | NI common | SBC memo | D&A | Capex | WC investment | Other reinvest. | Net borrowing | Owner cash |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 8.320 | 2.632 | 5.688 | — | 5.688 | 8.484 | 30.300 | 109.080 | (4.848) | 3.000 | 24.779 | (46.465) |
| 2 | 12.194 | 4.145 | 8.049 | — | 8.049 | 9.463 | 47.313 | 94.627 | (3.154) | 8.000 | 16.800 | (27.310) |
| 3 | 15.773 | 5.035 | 10.737 | — | 10.737 | 8.825 | 56.482 | 79.428 | — | 6.000 | 9.323 | (8.885) |
| 4 | 16.921 | 5.618 | 11.303 | .565 | 10.738 | 7.171 | 50.199 | 62.748 | .896 | 5.000 | 5.941 | (1.767) |
| 5 | 15.613 | 5.989 | 9.624 | .962 | 8.661 | 4.950 | 39.600 | 46.201 | 1.650 | 4.000 | 3.946 | .357 |
| 6 | 13.771 | 6.236 | 7.535 | 1.130 | 6.405 | 4.162 | 34.959 | 39.954 | 1.665 | 3.000 | 3.111 | (.143) |
| 7 | 12.324 | 6.431 | 5.893 | 1.061 | 4.833 | 3.340 | 30.063 | 35.073 | 1.670 | 2.500 | 2.957 | (1.391) |
| 8 | 11.287 | 6.615 | 4.672 | .934 | 3.737 | 3.380 | 27.040 | 32.110 | 1.690 | 2.000 | 2.821 | (2.201) |
| 9 | 10.987 | 6.792 | 4.196 | .881 | 3.314 | 3.440 | 25.797 | 30.956 | 1.720 | 1.800 | 2.795 | (2.569) |
| 10 | 11.200 | 6.966 | 4.234 | .889 | 3.345 | 3.560 | 26.700 | 32.040 | 1.780 | 1.780 | 2.867 | (2.689) |

Period-10 bridge:

\[
3.345+26.700-32.040-1.780-1.780+2.867
=\mathbf{-2.689}.
\]

### Operating balance sheet and discounting

| P | Opening IC | Net investment | Closing IC | Opening debt | Net borrowing | Closing debt | Closing equity IC | Discount factor | PV owner cash |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 121.051 | 76.932 | 197.983 | 38.989 | 24.779 | 63.768 | 134.215 | 1.093900 | (42.476) |
| 2 | 197.983 | 52.159 | 250.142 | 63.768 | 16.800 | 80.568 | 169.574 | 1.196617 | (22.823) |
| 3 | 250.142 | 28.946 | 279.088 | 80.568 | 9.323 | 89.891 | 189.197 | 1.308980 | (6.788) |
| 4 | 279.088 | 18.446 | 297.534 | 89.891 | 5.941 | 95.832 | 201.702 | 1.431893 | (1.234) |
| 5 | 297.534 | 12.250 | 309.784 | 95.832 | 3.946 | 99.778 | 210.007 | 1.566347 | .228 |
| 6 | 309.784 | 9.659 | 319.443 | 99.778 | 3.111 | 102.889 | 216.554 | 1.713428 | (.084) |
| 7 | 319.443 | 9.181 | 328.624 | 102.889 | 2.957 | 105.845 | 222.778 | 1.874318 | (.742) |
| 8 | 328.624 | 8.760 | 337.384 | 105.845 | 2.821 | 108.667 | 228.717 | 2.050317 | (1.074) |
| 9 | 337.384 | 8.679 | 346.063 | 108.667 | 2.795 | 111.462 | 234.600 | 2.242842 | (1.146) |
| 10 | 346.063 | 8.900 | 354.963 | 111.462 | 2.867 | 114.329 | 240.634 | 2.453444 | (1.096) |

## O5 — Balance-sheet break

This path is valued through pre-event funding requirements and common recovery, not a perpetuity. A major SI repricing or termination reduces utilization while fixed investment continues. Interest rises to 9% and 12%; ordinary new borrowing closes in period 3.

### Pre-event schedule

| P / end date | Space rev. | Conn. rev. | SI rev. | Total rev. | Op. margin | Operating income | Interest | NI common | SBC memo | D&A | Capex | WC inv. | Other | Net borrowing | Owner cash |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 / 2027-11-11 | 5.000 | 25.000 | 58.000 | 88.000 | (9.66%) | (8.500) | 2.632 | (11.132) | 7.040 | 22.000 | 85.008 | (1.760) | 2.000 | 20.371 | (54.008) |
| 2 / 2028-11-11 | 4.500 | 28.000 | 55.000 | 87.500 | (16.06%) | (14.050) | 5.342 | (19.392) | 6.125 | 24.500 | 70.000 | — | 5.000 | 16.265 | (53.627) |
| 3 / 2029-11-11 | 4.000 | 30.000 | 40.000 | 74.000 | (22.43%) | (16.600) | 9.075 | (25.675) | 3.700 | 22.200 | 39.960 | 2.220 | 3.000 | — | (48.655) |

Period-3 bridge:

\[
-25.675+22.200-39.960-2.220-3.000+0
=\mathbf{-48.655}.
\]

| P | Opening IC | Net investment | Closing IC | Opening debt | Net borrowing | Closing debt | Discount factor | PV owner cash |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 121.051 | 63.248 | 184.299 | 38.989 | 20.371 | 59.360 | 1.093900 | (49.372) |
| 2 | 184.299 | 50.500 | 234.799 | 59.360 | 16.265 | 75.626 | 1.196617 | (44.816) |
| 3 | 234.799 | 22.980 | 257.779 | 75.626 | — | 75.626 | 1.308980 | (37.170) |

Pre-event owner funding has present value $(131.358) billion. Adding $67.378 billion of excess assets gives $(63.980) billion, or $(4.53) per share, before the zero floor. Common recovery is $0. The positive modeled accounting invested-capital balance is not a liquidation appraisal and does not overcome senior debt, lease and commitment claims.

# Terminal economics and valuation

Period-10 revenue growth is 3.29% in O1, 3.47% in O2, 2.17% in O3 and 3.50% in O4, each within two percentage points of `g`.

Terminal cash flow is period 11, using period-10 margins and reinvestment ratios and 3.5% growth:

\[
TV_{10}=\frac{\text{period-11 owner cash}}{r-g}.
\]

| ID | Terminal revenue: Space / Conn. / SI | Op. margin | NI | D&A | Capex | WC | Other | Net investment | Net borrowing | Owner cash | Reinvestment / NI | `g` / reinvestment | Balance-sheet incremental return | TV at P10 |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| O1 | 15.525 / 155.250 / 414.000 = 584.775 | 28.99% | 128.421 | 70.173 | 87.716 | 5.848 | — | 23.391 | 7.534 | 112.564 | 18.21% | 19.22% | 24.51% | 1,911.107 |
| O2 | 8.280 / 82.800 / 310.500 = 401.580 | 24.28% | 72.152 | 44.174 | 56.221 | 4.016 | — | 16.063 | 5.174 | 61.263 | 22.26% | 15.72% | 20.53% | 1,040.111 |
| O3 | 12.420 / 124.200 / 36.225 = 172.845 | 22.42% | 27.634 | 15.556 | 20.741 | 1.728 | — | 6.914 | 2.227 | 22.947 | 25.02% | 13.99% | 18.95% | 389.586 |
| O4 | 8.280 / 72.450 / 103.500 = 184.230 | 6.29% | 3.513 | 27.635 | 33.161 | 1.842 | 1.842 | 9.212 | 2.967 | (2.732) | 262.24% | 1.33% | 4.26% | (46.382) |

O1’s return above `r` depends on the Research-stage structural reusable-launch process/cost advantage, Starlink efficient scale, regulatory standing and integrated distribution remaining effective after period 10.

O2’s excess return is outcome-dependent: it requires X/Grok/Cursor participation-network and proprietary-interaction-data advantages to create profitable internal demand after external compute scarcity fades. If those barriers do not persist, this path resolves toward O3 or O4.

O3’s excess return relies on Starlink’s efficient scale, regulatory placements, installed distribution and reusable-launch process advantage. The capex correction prevents terminal growth from being treated as free.

O4’s 1.33% implied return on new capital and 4.26% balance-sheet incremental return are below `r`; no moat is used to support terminal excess returns.

### DCF and sensitivities

| ID | PV period cash flows | PV terminal | Excess assets | Unfloored equity | Per share after floor | Net borrowing zero | `r − 100bp` | `r + 100bp` | P6 growth/margins/reinvestment ratios held |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| O1 | 439.507 | 778.949 | 67.378 | 1,285.834 | **91.10** | 86.36 | 110.66 | 77.25 | 94.77 |
| O2 | 272.293 | 423.939 | 67.378 | 763.610 | **54.10** | 50.67 | 64.86 | 46.45 | 54.68 |
| O3 | 85.807 | 158.791 | 67.378 | 311.976 | **22.10** | 20.65 | 26.16 | 19.21 | 34.18 |
| O4 | (77.235) | (18.905) | 67.378 | (28.761) | **0.00** | 0.00 | 0.00 | 0.00 | 0.00 |
| O5 | (131.358) | — | 67.378 | (63.980) | **0.00** | 0.00 | N/A | N/A | N/A |

The probability-weighted sensitivity is $49.86 at `r − 100bp`, $35.29 at `r + 100bp`, and $46.09 with period-6 growth, mix, margins and reinvestment ratios held thereafter.

The pre-fade sensitivity deliberately removes the scheduled post-period-6 convergence: period-6 revenue growth, segment mix, margins, capex, D&A, working capital and other-reinvestment ratios are held through period 10 and into the terminal calculation.

## Limitations and reconciliation to Weigh

- O1, O2 and O4 reproduce the Weigh-stage mature owner-cash margins when net borrowing is removed: 17.99%, 13.99% and (3.12%), respectively.
- O3’s earlier 15% margin assumed capex equal to D&A while retaining terminal growth. That was internally inconsistent. Raising capex to 12% produces an 11.99% no-borrow owner-cash margin and a 13.99% implied return on new capital.
- The model does not assume management’s $500 billion–$1 trillion December 2027 ARR claim. O1 period-1 revenue is $198.640 billion and O2 is $181.640 billion.
- The Anthropic contract is not treated as irrevocable backlog because either party can terminate on 90 days’ notice after the initial period.
- Shares remain fixed as required. Consequently, possible future spectrum consideration, employee grants and capital raises are not represented by additional shares. O4 instead treats owner funding as a negative cash flow at `r`.
- No post-September 30 balance sheet is available. The treatment of the six-week gap to the valuation date is therefore a stated judgment rather than a sourced balance-sheet roll-forward.
- No market quote, analyst estimate, consensus forecast or reverse DCF influenced any outcome, probability or operating assumption.

## Change log

| Finding | ID | Probability before → after | Value before → after |
|---|---|---|---|
| M1 — First forward DCF for integrated scaling, including terminal reinvestment and financing | O1 | 0.28 → 0.28 | Not modeled → $91.10 |
| M2 — First forward DCF for terrestrial compute-led scaling | O2 | 0.17 → 0.17 | Not modeled → $54.10 |
| M3 — Terminal-growth calculation required capex above the Weigh-stage endpoint | O3 | 0.30 → 0.30 | Not modeled → $22.10 |
| M4 — Persistent negative owner cash consumes excess assets; common-equity floor binds | O4 | 0.20 → 0.20 | Not modeled → $0.00; unfloored $(2.04) |
| M5 — Pre-event funding and zero common recovery produce a negative unfloored value | O5 | 0.05 → 0.05 | Not modeled → $0.00; unfloored $(4.53) |

## Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | Integrated flywheel | 0.28 | **$91.10** |
| O2 | Compute pivot | 0.17 | **$54.10** |
| O3 | Connectivity anchor | 0.30 | **$22.10** |
| O4 | Capital overbuild | 0.20 | **$0.00** |
| O5 | Balance-sheet break | 0.05 | **$0.00** |