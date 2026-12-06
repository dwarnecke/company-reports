Constants — **\(r=9.29\%=4.88\%\) U.S. Treasury nominal 10-year par yield (November 9, 2026) \(+4.41\%\) Damodaran implied U.S. ERP, trailing-12-month adjusted payout (November 1, 2026); valuation date November 9, 2026; diluted shares 24.242 billion; excess assets $133.783 billion; \(L=$33.366bn/$94.837bn=35.1825\%\); schedules are USD billions except per-share amounts.** Sources: [U.S. Treasury, Daily Treasury Par Yield Curve Rates, November 9 row and 10-year column](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value=2026&type=daily_treasury_yield_curve); [Aswath Damodaran, Equity Risk Premiums, November 1, 2026 update](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm).

# NVIDIA Corporation — Model stage

**Security:** NVIDIA Corporation common stock, ticker NVDA, Nasdaq Global Select Market.

**Classifications:** S = sourced fact; D = derived amount; J = analytical judgment. Sources were retrieved November 9, 2026, 15:56–16:18 CST. Unrounded decimal calculations are reproduced in [03-model-dcf.ps1](C:/Users/Dylan/projects/company-reports/NVDA/NVDA-20261109T213929Z-0dbd/workings/03-model-dcf.ps1), SHA-256 `196362F2674CCA5B3A937C88A1204732F7D7699BC0EDA411EE180D88BCD3A4EE`. The script’s known-answer test gives `100/1.10 = 90.90909090909090909090909091`.

No market quotation, analyst estimate, price target, consensus forecast, reverse DCF or desired result entered the assumptions.

## Rate

The newest available Treasury observation on the valuation date was **4.88% (S)** for the nominal 10-year par yield. Damodaran’s newest monthly adjusted-payout ERP was **4.41% (S)** on November 1.

\[
r=0.0488+0.0441=0.0929
\]

The preliminary October ERP of 4.20% was superseded during the source check by the November update. **The correct hurdle is therefore 9.29%, not 9.08%.** Every outcome uses 9.29%; sensitivities use only 8.29% and 10.29%.

## Starting operating balance sheet and timing

The latest filed balance sheet is July 26, 2026:

| Component | Calculation | Amount |
|---|---|---:|
| Operating NWC | AR 63.059 + inventory 31.575 + prepaid 3.409 − AP 15.059 − accrued liabilities 26.960 | $56.024bn D |
| Net fixed assets | PP&E 14.285 + intangibles 2.998 | $17.283bn D |
| Other operating assets | Goodwill 21.125 + lease assets 5.390 − lease liabilities 4.985 | $21.530bn D |
| Invested capital | Sum above | **$94.837bn D** |
| Debt | Filed carrying amount | **$33.366bn S** |
| \(L\) | 33.366 / 94.837 | **35.1825% D** |

[NVIDIA, FY2027 Q2 Form 10-Q, Condensed Consolidated Balance Sheets p. 5 and Note 9 “Debt,” pp. 16–17](https://www.sec.gov/Archives/edgar/data/1045810/000104581026000075/nvda-20260726.htm).

The debt table’s $33.5 billion face amount and effective rates produce a **4.4102% weighted effective rate (D)**. The modeled refinancing path is 4.4102%, 4.50%, 4.60%, 4.70%, 4.80%, then 4.90% through the terminal year. This reflects the 4.25%–5.625% coupons on the June 2026 issuance and replacement of older low-coupon notes. NVIDIA was covenant-compliant and had an undrawn $25 billion commercial-paper program at July 26. No filing evidence establishes different lender-provided leverage in O1–O4, so all use \(L\). O5 assumes no incremental lender funding once the default mechanism begins.

### Cash after the latest balance-sheet date

Q3 FY2027 ended before the valuation date but remained unpublished. It is not counted as a future receipt. The opening operating balance sheet is rolled from July 26 to November 9 using:

- Q3 revenue: $108.0 billion, the guidance midpoint (S).
- Capex: 2.5% of revenue, or $2.700 billion (J).
- D&A: 1.2%, or $1.296 billion (J).
- Working-capital investment: $8.640 billion (J).

This raises estimated opening invested capital to **$104.881 billion (D)**. Opening debt remains the last filed $33.366 billion.

The split of post-July cash among buybacks, dividends and financial investments was not published by the valuation date. Therefore the research-stage **$133.783 billion excess-asset amount is held unchanged**, and no Q3 receipt is counted again in P1. This is a limitation and likely conservative if Q3 cash accumulated rather than being distributed or invested.

Periods are twelve-month, valuation-date periods:

| Period | End date |
|---:|---|
| 1 | November 9, 2027 |
| 2 | November 9, 2028 |
| 3 | November 9, 2029 |
| 4 | November 9, 2030 |
| 5 | November 9, 2031 |
| 6 | November 9, 2032 |
| 7 | November 9, 2033 |
| 8 | November 9, 2034 |
| 9 | November 9, 2035 |
| 10 | November 9, 2036 |

## Period 1 construction

P1 comprises exactly 365 future days: 83/98 of FY2027 Q4, three full 91-day FY2028 quarters, and 9/91 of FY2028 Q4.

| Outcome | Remaining FY27 Q4 | FY28 Q1 | FY28 Q2 | FY28 Q3 | First 9 days FY28 Q4 | P1 revenue |
|---|---:|---:|---:|---:|---:|---:|
| O1 | $105.0bn from $124bn full-quarter | $145.0bn | $165.0bn | $182.0bn | $19.8bn from $200bn | **$616.8bn** |
| O2 | 101.6 | 130.0 | 138.0 | 145.0 | 14.8 | **529.5** |
| O3 | 98.2 | 120.0 | 122.0 | 120.0 | 11.7 | **471.9** |
| O4 | 99.9 | 122.0 | 118.0 | 105.0 | 8.9 | **453.8** |

Management guided Q3 FY2027 revenue to $108 billion ±2%, gross margin to 74% ±0.5 points, GAAP operating expense to $9.2 billion and the FY2027 tax rate to 16%–18%. Management also preliminarily expected FY2028 revenue to grow approximately 70%, FY2028 gross margin to settle at 72%–73%, and Q4 FY2027 gross margin to bottom at 71%–72%. [NVIDIA, Q2 FY2027 earnings release, “Outlook”](https://nvidianews.nvidia.com/news/nvidia-announces-financial-results-for-second-quarter-fiscal-2027); [NVIDIA, Q2 FY2027 corrected earnings-call transcript, pp. 3–8, especially revenue, margin and supply comments](https://investor.nvidia.com/files/content_files/TRANSCRIPT_-NVIDIA-Corp-NVDA-US-Q2-2027-Earnings-Call-26-August-2026-5_00-PM-ET.pdf).

Q2 annualized run rates are derived from the filed quarter:

- Revenue: \(96.221\times4=$384.884\) billion.
- Gross margin: 75.0%.
- Operating margin: \(63.734/96.221=66.24\%\).
- Capex: \((4.434-1.757)\times4=$10.708\) billion.
- D&A: \((2.124-0.997)\times4=$4.508\) billion.
- Tax: \(11.819/71.507=16.53\%\).

[NVIDIA Q2 FY2027 10-Q, income and cash-flow statements, pp. 3 and 7](https://www.sec.gov/Archives/edgar/data/1045810/000104581026000075/nvda-20260726.htm); [NVIDIA Q1 FY2027 10-Q, cash-flow statement p. 7](https://www.sec.gov/Archives/edgar/data/1045810/000104581026000052/nvda-20260426.htm).

| Line | Outcome values | Guidance, annualized where meaningful | Latest-quarter annualized run rate | Management target or signed contract |
|---|---|---|---|---|
| Revenue | O1 616.8; O2 529.5; O3 471.9; O4 453.8 | Q3 midpoint ×4 = $432.0bn | $384.884bn | FY2028 approximately +70% y/y; no signed revenue amount supports the whole target |
| Gross margin | O1 72.5%; O2 72.0%; O3 70.0%; O4 69.0% | Q3 74.0% ±0.5 points | 75.0% | Q4 FY27 71%–72%; FY28 72%–73% |
| Capex | O1 21.6; O2 18.5; O3 16.5; O4 22.7 | No guidance | $10.708bn | $8bn filed capital-expenditure commitments, not a P1 spending target |
| D&A | O1 8.0; O2 6.9; O3 6.1; O4 5.9 | No guidance | $4.508bn | None |
| Tax rate | All 17.0% | FY27 16%–18% | 16.53% | No FY28 target |

### Required P1 deviation explanations

- O1 revenue is 42.8% above the annualized guidance midpoint and 60.3% above Q2’s run rate. Its modeled FY2028 quarters total $692 billion, 68.9% above the modeled $409.8 billion FY2027, intentionally tracking management’s approximately 70% preliminary target.
- O2 is 22.6% above annualized guidance and 37.6% above the run rate. It assumes Rubin initially expands supply but falls well short of management’s FY2028 target as multi-sourcing increases.
- O3 is 9.2% above annualized guidance but 22.6% above the run rate. It includes Rubin’s initial ramp before substitution becomes observable in P3.
- O4 is 5.1% above annualized guidance and 17.9% above the run rate. It includes the contracted/supply-supported buildout before utilization and financing failures cause the subsequent decline.
- P1 capex is 54%–112% above the Q2 annualized run rate, reflecting the filed $8 billion capex commitment, data-center engineering infrastructure and the model’s required capacity for much larger P1 revenue.
- P1 D&A is 31%–78% above the Q2 run rate because the operating balance sheet rolls forward the corresponding capital additions.

**Earlier-stage timing finding:** O1’s $616.8 billion P1 revenue is 103.6% above the July 2026 TTM baseline, outside Weigh’s shorthand “45%–70% P1 growth” descriptor. That descriptor compared a valuation-date period mostly covering FY2028 with a TTM ending 3½ months before valuation. The component construction above corrects the timing error. O1 and its 32% probability are retained.

## Common modeling conventions

Net income excludes income on the separately valued financial assets. It is calculated as operating income less interest and tax. Tax benefits are not recognized on modeled losses.

\[
\text{Owner cash}
=\text{common net income}+\text{D\&A}-\text{capex}
-\Delta\text{NWC}-\text{other reinvestment}+\text{net borrowing}
\]

SBC remains in operating expense and is never added back. Acquisitions, dividends and buybacks are not separate forecast flows. Shares remain 24.242 billion with no buyback accretion.

For O1–O4:

\[
\text{net borrowing}_t
=L(\text{capex}-\text{D\&A}+\Delta\text{NWC}+\text{other reinvestment})
\]

A negative result is a debt repayment. The operating balance sheet rolls forward NWC, net fixed assets and other operating investment; operating common equity equals invested capital less debt.

NVIDIA does not disclose units or average selling prices for Hyperscale, ACIE or Edge. The volume and price/mix splits below are therefore **J**, calibrated to disclosed segment revenue, management’s supply statements and each outcome mechanism. Actual segment revenue totals are the modeled result of the two drivers.

## Assumption register

| Assumption | Definition and period | Value and outcomes | Evidence | Uncertainty |
|---|---|---|---|---|
| Equity hurdle | Treasury 10-year + adjusted-payout ERP | 9.29%, all outcomes | Treasury November 9; Damodaran November 1 | Both terms change with markets; policy fixes newest observations |
| Segment starting point | Q2 FY27 revenue buckets | Hyperscale 48.710, ACIE 40.313, Edge 7.198 | [Q2 10-Q, MD&A “Revenue by Market Platform,” p. 27](https://www.sec.gov/Archives/edgar/data/1045810/000104581026000075/nvda-20260726.htm) | No units, ASPs or segment assets disclosed |
| O1 P1/FY28 | Supply-constrained Rubin/platform expansion | P1 616.8; modeled FY28 692 | Management approximately 70% target; Rubin orders from major hyperscalers, clouds and OEMs, transcript pp. 3–8 | Preliminary, not contractual backlog |
| Gross margins | Revenue less product and supply costs | O1 72.5%→71.5%; O2 72%→64%; O3 70%→48%; O4 69%→45% trough→59% | Q2 75%; Q4/FY28 management target; five-year 56.9%–75.0% history | Memory cost, mix, pricing and provisions |
| Operating expense | Includes SBC; no addback | Produces terminal operating margins 62.3%, 51%, 30%, 44% | FY22–FY26 operating margins 15.66%–62.42%; TTM 65.21% | R&D needed to sustain architecture cadence |
| Tax | Cash/GAAP effective-rate proxy | 17% P1–P2, 18% P3–P4, 19% P5–P6, 20% thereafter | FY27 guidance 16%–18%; historical tax disclosures | Jurisdiction mix and discrete tax items |
| Capex | Cash purchases of PP&E/intangibles | Outcome-specific schedules; terminal 2.8%, 2.8%, 2.0%, 2.5% of revenue | FY22–FY26 range 1.75%–6.80%; $8bn commitments | Fabless structure shifts substantial capital to suppliers |
| D&A | Depreciation and amortization | Terminal 2.0%, 2.0%, 2.0%, 2.7% of revenue | FY22–FY26 range 1.32%–5.72% | Future lease and infrastructure mix |
| Working capital | Target operating NWC/revenue; investment is annual change | O1 16%→10%; O2 16%→11.5%; O3 16%→9%; O4 peaks at 22%, ends 10% | TTM cash WC investment 13.45% of revenue; July AR/inventory increase and extended terms | Customer payment terms and inventory transitions |
| Other reinvestment | Operating advances, infrastructure support and ecosystem outlays not in capex | O1 2%→0.5%; O2 2%→0.5%; O3 3%→0.5%; O4 $10bn–$41bn during stress | $366bn commitments and customer/infrastructure support | Timing, recoverability and accounting classification |
| O4 loss test | Cumulative realized ecosystem loss | $10bn, $25bn, $40bn, $20bn, $10bn, then $3.5bn; total $108.5bn | Filed maximum guarantee exposure of $108.5bn | Representative severe path; not a current liability forecast |
| Leverage | Debt/invested capital | 35.1825%, O1–O4 | July balance sheet and debt table | No evidence of outcome-specific lender leverage |
| Debt cost | Interest on opening debt | 4.4102%→4.9% | Filed effective rates and maturities | Future refinancing spreads |
| Excess assets | Research-stage separately valued assets | $133.783bn, O1–O4 | Filed cash, debt securities, public and nonmarketable securities | Lockups, tax, liquidity and post-July changes |
| Shares | Constant diluted count | 24.242bn | Research-stage cover shares plus dilutive securities | No buyback accretion |
| Terminal growth | Growth after P10 | O1 3%; O2 2.5%; O3/O4 0% | P10 growth fades to 3.99%, 1.53%, 1.15%, 1.00% | Long-duration demand and inflation |
| O5 recovery | Common recovery after restructuring | Zero; no excess-asset add-on | Senior debt, operating commitments and guarantees rank ahead of common | Recovery could differ; no evidence supports a positive common amount |

Historical ratios used above come from the five most recent annual filings: [FY2026 10-K, financial statements pp. 51–55 and Notes 9, 13 and 16](https://www.sec.gov/Archives/edgar/data/1045810/000104581026000021/nvda-20260125.htm); [FY2025 10-K](https://www.sec.gov/Archives/edgar/data/1045810/000104581025000023/nvda-20250126.htm); [FY2024 10-K](https://www.sec.gov/Archives/edgar/data/1045810/000104581024000029/nvda-20240128.htm); [FY2023 10-K](https://www.sec.gov/Archives/edgar/data/1045810/000104581023000017/nvda-20230129.htm); [FY2022 10-K](https://www.sec.gov/Archives/edgar/data/1045810/000104581022000036/nvda-20220130.htm).

NVIDIA’s $279 billion supply commitments, $366 billion total scheduled commitments and $108.5 billion maximum guarantees are reported in [Q2 FY2027 Form 10-Q, Note 10, pp. 17–19](https://www.sec.gov/Archives/edgar/data/1045810/000104581026000075/nvda-20260726.htm).

# O1 — Platform compounds

**Probability 32.0%. Value $483.84/share; $478.32 with net borrowing set to zero.**

The representative path follows management’s FY2028 supply-supported target, with ACIE initially growing faster than Hyperscale and non-GPU platform layers becoming material. Growth fades to 3.99% in P10 and 3% terminal growth.

### Segment drivers

Parentheses show annual volume growth / price-mix change.

| P | End | Hyperscale revenue | ACIE revenue | Edge revenue | Total |
|---:|---|---:|---:|---:|---:|
| 1 | 2027-11-09 | 302.2 (component) | 271.4 (component) | 43.2 (component) | 616.8 |
| 2 | 2028-11-09 | 408.6 (30% / 4%) | 381.0 (35% / 4%) | 50.6 (15% / 2%) | 840.3 |
| 3 | 2029-11-09 | 513.5 (22% / 3%) | 494.5 (26% / 3%) | 57.9 (12% / 2%) | 1,065.8 |
| 4 | 2030-11-09 | 618.0 (18% / 2%) | 605.3 (20% / 2%) | 64.9 (10% / 2%) | 1,288.2 |
| 5 | 2031-11-09 | 718.6 (14% / 2%) | 710.0 (15% / 2%) | 70.8 (8% / 1%) | 1,499.4 |
| 6 | 2032-11-09 | 809.6 (11% / 1.5%) | 807.1 (12% / 1.5%) | 75.8 (6% / 1%) | 1,692.6 |
| 7 | 2033-11-09 | 891.3 (9% / 1%) | 888.6 (9% / 1%) | 80.4 (5% / 1%) | 1,860.3 |
| 8 | 2034-11-09 | 963.3 (7% / 1%) | 960.3 (7% / 1%) | 84.4 (4% / 1%) | 2,008.0 |
| 9 | 2035-11-09 | 1,021.5 (5% / 1%) | 1,018.4 (5% / 1%) | 87.9 (3% / 1%) | 2,127.7 |
| 10 | 2036-11-09 | 1,062.7 (3% / 1%) | 1,059.4 (3% / 1%) | 90.5 (2% / 1%) | 2,212.6 |

### Income schedule

| P | Revenue | GM | Gross profit | OpEx | Operating income / margin | Interest | Tax | Net income | SBC in expense |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 616.8 | 72.5% | 447.2 | 52.4 | 394.8 / 64.0% | 1.5 | 66.9 | 326.4 | 17.3 |
| 2 | 840.3 | 73.0% | 613.4 | 67.2 | 546.2 / 65.0% | 2.5 | 92.4 | 451.3 | 22.7 |
| 3 | 1,065.8 | 73.5% | 783.4 | 83.1 | 700.3 / 65.7% | 3.5 | 125.4 | 571.3 | 27.7 |
| 4 | 1,288.2 | 74.0% | 953.3 | 100.5 | 852.8 / 66.2% | 4.5 | 152.7 | 695.6 | 32.2 |
| 5 | 1,499.4 | 74.0% | 1,109.6 | 120.0 | 989.6 / 66.0% | 5.6 | 187.0 | 797.1 | 36.0 |
| 6 | 1,692.6 | 73.5% | 1,244.0 | 138.8 | 1,105.2 / 65.3% | 6.5 | 208.8 | 890.0 | 38.9 |
| 7 | 1,860.3 | 73.0% | 1,358.0 | 158.1 | 1,199.9 / 64.5% | 7.3 | 238.5 | 954.1 | 40.9 |
| 8 | 2,008.0 | 72.5% | 1,455.8 | 176.7 | 1,279.1 / 63.7% | 8.0 | 254.2 | 1,016.9 | 42.2 |
| 9 | 2,127.7 | 72.0% | 1,532.0 | 191.5 | 1,340.5 / 63.0% | 8.6 | 266.4 | 1,065.5 | 42.6 |
| 10 | 2,212.6 | 71.5% | 1,582.0 | 203.6 | 1,378.5 / 62.3% | 9.2 | 273.9 | 1,095.4 | 44.3 |

### Owner-cash bridge

| P | Net income | +D&A | −Capex | −WC investment | −Other reinvestment | +Net borrowing | Owner cash | PV |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 326.4 | 8.0 | 21.6 | 34.0 | 12.3 | 21.1 | 287.6 | 263.1 |
| 2 | 451.3 | 12.6 | 33.6 | 27.4 | 12.6 | 21.5 | 411.8 | 344.8 |
| 3 | 571.3 | 19.2 | 42.6 | 23.2 | 12.8 | 20.9 | 532.8 | 408.2 |
| 4 | 695.6 | 25.8 | 49.0 | 18.2 | 12.9 | 19.1 | 660.3 | 462.9 |
| 5 | 797.1 | 31.5 | 52.5 | 12.5 | 12.0 | 16.0 | 767.6 | 492.3 |
| 6 | 890.0 | 35.5 | 55.9 | 14.7 | 11.8 | 16.5 | 859.6 | 504.5 |
| 7 | 954.1 | 39.1 | 57.7 | 10.0 | 11.2 | 14.0 | 928.3 | 498.5 |
| 8 | 1,016.9 | 40.2 | 60.2 | 6.2 | 10.0 | 12.8 | 993.4 | 488.0 |
| 9 | 1,065.5 | 42.6 | 61.7 | 6.2 | 10.6 | 12.7 | 1,042.2 | 468.5 |
| 10 | 1,095.4 | 44.3 | 62.0 | 4.2 | 11.1 | 11.6 | 1,074.0 | 441.8 |

P1 check: \(326.4+8.0-21.6-34.0-12.3+21.1=$287.6\) billion.

### Operating balance sheet

| P | NWC | Net fixed | Other operating | Invested capital | Debt | Operating equity |
|---:|---:|---:|---:|---:|---:|---:|
| 1 | 98.7 | 32.3 | 33.9 | 164.8 | 54.5 | 110.4 |
| 2 | 126.0 | 53.3 | 46.5 | 225.8 | 75.9 | 149.9 |
| 3 | 149.2 | 76.7 | 59.3 | 285.2 | 96.8 | 188.4 |
| 4 | 167.5 | 99.9 | 72.1 | 339.5 | 115.9 | 223.6 |
| 5 | 179.9 | 120.9 | 84.1 | 385.0 | 131.9 | 253.1 |
| 6 | 194.6 | 141.2 | 96.0 | 431.8 | 148.4 | 283.4 |
| 7 | 204.6 | 159.8 | 107.1 | 471.6 | 162.4 | 309.2 |
| 8 | 210.8 | 179.9 | 117.2 | 507.9 | 175.2 | 332.7 |
| 9 | 217.0 | 199.0 | 127.8 | 543.9 | 187.8 | 356.1 |
| 10 | 221.3 | 216.7 | 138.9 | 576.9 | 199.4 | 377.5 |

### Partition-rule tests

Thresholds: O4 requires cumulative loss ≥$15.1485 billion and C&N-proxy revenue ≥20% below peak. O3 requires ≥3 non-NVIDIA-majority complexes and C&N revenue ≥10% below peak or C&N margin below 50%, for two consecutive ends. O1 requires NVIDIA material at ≥4 complexes, platform revenue ≥$30.297 billion or ≥10% of Data Center, and debt-neutral owner-cash margin ≥35%, for two consecutive ends no earlier than P3. Table flags are single-period passes.

| P | Default | Cum. loss | C&N decline | Non-NVDA | C&N margin | NVIDIA | Platform revenue / %DC | Debt-neutral OCF margin | O4 | O3 | O1 |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 0 | 0.0 | 0.0% | 0 | 69.0% | 3 | 49.3 / 8.6% | 43.4% | 0 | 0 | 0 |
| 2 | 0 | 0.0 | 0.0% | 0 | 70.0% | 4 | 84.0 / 10.6% | 46.7% | 0 | 0 | 1 |
| 3 | 0 | 0.0 | 0.0% | 0 | 70.7% | 4 | 127.9 / 12.7% | 48.3% | 0 | 0 | 1 |
| 4 | 0 | 0.0 | 0.0% | 0 | 71.2% | 5 | 180.3 / 14.7% | 50.1% | 0 | 0 | 1 |
| 5 | 0 | 0.0 | 0.0% | 0 | 71.0% | 5 | 239.9 / 16.8% | 50.4% | 0 | 0 | 1 |
| 6 | 0 | 0.0 | 0.0% | 0 | 70.3% | 5 | 304.7 / 18.8% | 50.1% | 0 | 0 | 1 |
| 7 | 0 | 0.0 | 0.0% | 0 | 69.5% | 5 | 372.1 / 20.9% | 49.5% | 0 | 0 | 1 |
| 8 | 0 | 0.0 | 0.0% | 0 | 68.7% | 5 | 421.7 / 21.9% | 49.2% | 0 | 0 | 1 |
| 9 | 0 | 0.0 | 0.0% | 0 | 68.0% | 5 | 468.1 / 22.9% | 48.7% | 0 | 0 | 1 |
| 10 | 0 | 0.0 | 0.0% | 0 | 67.3% | 5 | 508.9 / 24.0% | 48.3% | 0 | 0 | 1 |

O1 is assigned at P3 after consecutive P2 and P3 passes. No adverse test passes.

### Terminal and valuation

| Item | O1 |
|---|---:|
| Terminal revenue | $2,279.0bn |
| Growth / gross / operating margin | 3.0% / 71.5% / 62.3% |
| D&A / capex / WC investment / other reinvestment | 45.6 / 63.8 / 6.6 / 11.4 |
| Net reinvestment / net borrowing | 36.3 / 12.8 |
| Terminal owner cash | $1,104.5bn |
| Reinvestment rate | 3.19% of NOPAT |
| \(g/\text{reinvestment rate}\) | 93.96% |
| Balance-sheet incremental return | 91.23% |
| Terminal value / present value | 17,560.0 / 7,223.0 |
| Operating equity value | $11,595.6bn |
| + Excess assets | 133.8 |
| Equity value | **$11,729.3bn** |
| Per share | **$483.84** |
| Net borrowing zero | $478.32 |
| \(r-100\) bp / \(r+100\) bp | $584.29 / $411.30 |
| P5 ratios held through terminal | $504.92 |

The terminal return exceeds \(r\) and rests on research’s structural moats: CUDA switching costs, the CUDA developer/complement network, qualified distribution across clouds and OEMs, and efficient scale in integrated accelerator-networking-software development. It remains below the distorted FY2026 accounting ROIC of 225.59%, which benefited from expensed R&D and off-balance-sheet commitments.

# O2 — Contested standard

**Probability 41.0%. Value $205.40/share; $202.63 with net borrowing set to zero.**

NVIDIA remains the leading merchant platform, but customer-designed accelerators and merchant competitors cap growth and drive price/mix pressure. P10 growth fades to 1.53%, below the 2.5% terminal rate.

### Segment drivers

| P | End | Hyperscale revenue | ACIE revenue | Edge revenue | Total |
|---:|---|---:|---:|---:|---:|
| 1 | 2027-11-09 | 264.7 (component) | 227.7 (component) | 37.1 (component) | 529.5 |
| 2 | 2028-11-09 | 324.0 (20% / 2%) | 290.3 (25% / 2%) | 41.2 (10% / 1%) | 655.5 |
| 3 | 2029-11-09 | 373.1 (14% / 1%) | 346.0 (18% / 1%) | 44.9 (8% / 1%) | 764.0 |
| 4 | 2030-11-09 | 410.4 (10% / 0%) | 387.5 (12% / 0%) | 48.5 (7% / 1%) | 846.4 |
| 5 | 2031-11-09 | 443.2 (8% / 0%) | 418.1 (9% / −1%) | 51.0 (5% / 0%) | 912.3 |
| 6 | 2032-11-09 | 465.1 (6% / −1%) | 438.8 (6% / −1%) | 53.0 (4% / 0%) | 956.9 |
| 7 | 2033-11-09 | 478.9 (4% / −1%) | 451.8 (4% / −1%) | 54.6 (3% / 0%) | 985.3 |
| 8 | 2034-11-09 | 493.3 (3% / 0%) | 465.3 (3% / 0%) | 56.2 (3% / 0%) | 1,014.8 |
| 9 | 2035-11-09 | 503.1 (2% / 0%) | 474.6 (2% / 0%) | 57.4 (2% / 0%) | 1,035.1 |
| 10 | 2036-11-09 | 510.7 (1.5% / 0%) | 481.7 (1.5% / 0%) | 58.5 (2% / 0%) | 1,050.9 |

### Income schedule

| P | Revenue | GM | Gross profit | OpEx | Operating income / margin | Interest | Tax | Net income | SBC |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 529.5 | 72.0% | 381.2 | 47.7 | 333.6 / 63.0% | 1.5 | 56.5 | 275.6 | 14.8 |
| 2 | 655.5 | 70.5% | 462.1 | 62.3 | 399.8 / 61.0% | 2.2 | 67.6 | 330.1 | 18.4 |
| 3 | 764.0 | 69.0% | 527.1 | 76.4 | 450.7 / 59.0% | 2.9 | 80.6 | 367.2 | 20.6 |
| 4 | 846.4 | 68.0% | 575.6 | 88.9 | 486.7 / 57.5% | 3.6 | 86.9 | 396.1 | 22.0 |
| 5 | 912.3 | 67.0% | 611.3 | 100.4 | 510.9 / 56.0% | 4.3 | 96.3 | 410.4 | 22.8 |
| 6 | 956.9 | 66.0% | 631.6 | 110.0 | 521.5 / 54.5% | 4.8 | 98.2 | 418.5 | 23.0 |
| 7 | 985.3 | 65.5% | 645.3 | 118.2 | 527.1 / 53.5% | 5.1 | 104.4 | 417.6 | 22.7 |
| 8 | 1,014.8 | 65.0% | 659.6 | 121.8 | 537.9 / 53.0% | 5.4 | 106.5 | 426.0 | 23.3 |
| 9 | 1,035.1 | 64.5% | 667.6 | 129.4 | 538.3 / 52.0% | 5.6 | 106.5 | 426.1 | 22.8 |
| 10 | 1,050.9 | 64.0% | 672.6 | 136.6 | 536.0 / 51.0% | 5.8 | 106.0 | 424.1 | 23.1 |

### Owner-cash bridge

| P | Net income | +D&A | −Capex | −WC investment | −Other reinvestment | +Net borrowing | Owner cash | PV |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 275.6 | 6.9 | 18.5 | 20.1 | 10.6 | 14.9 | 248.2 | 227.1 |
| 2 | 330.1 | 9.8 | 24.9 | 16.9 | 11.8 | 15.4 | 301.7 | 252.6 |
| 3 | 367.2 | 13.8 | 29.0 | 13.0 | 11.5 | 14.0 | 341.5 | 261.6 |
| 4 | 396.1 | 16.9 | 30.5 | 8.1 | 10.2 | 11.2 | 375.5 | 263.2 |
| 5 | 410.4 | 19.2 | 31.0 | 5.0 | 9.1 | 9.1 | 393.5 | 252.4 |
| 6 | 418.5 | 20.1 | 30.6 | 1.5 | 7.7 | 6.9 | 405.8 | 238.1 |
| 7 | 417.6 | 20.7 | 29.6 | −1.1 | 6.9 | 5.2 | 408.1 | 219.1 |
| 8 | 426.0 | 20.3 | 29.4 | −1.2 | 6.1 | 4.9 | 416.9 | 204.8 |
| 9 | 426.1 | 20.7 | 29.0 | −2.6 | 5.2 | 3.8 | 419.1 | 188.4 |
| 10 | 424.1 | 21.0 | 29.4 | −3.4 | 5.3 | 3.6 | 417.4 | 171.7 |

P1 check: \(275.6+6.9-18.5-20.1-10.6+14.9=$248.2\) billion.

### Operating balance sheet

| P | NWC | Net fixed | Other operating | Invested capital | Debt | Operating equity |
|---:|---:|---:|---:|---:|---:|---:|
| 1 | 84.7 | 30.3 | 32.1 | 147.2 | 48.2 | 98.9 |
| 2 | 101.6 | 45.4 | 43.9 | 190.9 | 63.6 | 127.3 |
| 3 | 114.6 | 60.7 | 55.4 | 230.7 | 77.6 | 153.0 |
| 4 | 122.7 | 74.2 | 65.5 | 262.5 | 88.8 | 173.7 |
| 5 | 127.7 | 86.1 | 74.7 | 288.5 | 98.0 | 190.5 |
| 6 | 129.2 | 96.6 | 82.3 | 308.1 | 104.9 | 203.2 |
| 7 | 128.1 | 105.5 | 89.2 | 322.8 | 110.0 | 212.8 |
| 8 | 126.9 | 114.6 | 95.3 | 336.8 | 115.0 | 221.8 |
| 9 | 124.2 | 122.9 | 100.5 | 347.6 | 118.8 | 228.8 |
| 10 | 120.9 | 131.3 | 105.7 | 357.9 | 122.4 | 235.5 |

### Partition-rule tests

| P | Default | Cum. loss | C&N decline | Non-NVDA | C&N margin | NVIDIA | Platform revenue / %DC | Debt-neutral OCF margin | O4 | O3 | O1 |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 0 | 0.0 | 0.0% | 1 | 67.0% | 3 | 31.8 / 6.5% | 44.3% | 0 | 0 | 0 |
| 2 | 0 | 0.0 | 0.0% | 1 | 65.0% | 3 | 45.9 / 7.5% | 44.0% | 0 | 0 | 0 |
| 3 | 0 | 0.0 | 0.0% | 2 | 63.0% | 3 | 61.1 / 8.5% | 43.2% | 0 | 0 | 0 |
| 4 | 0 | 0.0 | 0.0% | 2 | 61.5% | 3 | 76.2 / 9.5% | 43.4% | 0 | 0 | 0 |
| 5 | 0 | 0.0 | 0.0% | 2 | 60.0% | 3 | 91.2 / 10.6% | 42.5% | 0 | 0 | 0 |
| 6 | 0 | 0.0 | 0.0% | 2 | 58.5% | 3 | 105.3 / 11.6% | 42.1% | 0 | 0 | 0 |
| 7 | 0 | 0.0 | 0.0% | 2 | 57.5% | 3 | 118.2 / 12.7% | 41.3% | 0 | 0 | 0 |
| 8 | 0 | 0.0 | 0.0% | 2 | 57.0% | 3 | 131.9 / 13.8% | 41.0% | 0 | 0 | 0 |
| 9 | 0 | 0.0 | 0.0% | 2 | 56.0% | 3 | 144.9 / 14.8% | 40.6% | 0 | 0 | 0 |
| 10 | 0 | 0.0 | 0.0% | 2 | 55.0% | 3 | 157.6 / 15.9% | 39.8% | 0 | 0 | 0 |

No prior outcome’s complete test passes. The path is assigned to O2 as the residual at P10.

### Terminal and valuation

| Item | O2 |
|---|---:|
| Terminal revenue | $1,077.2bn |
| Growth / gross / operating margin | 2.5% / 64.0% / 51.0% |
| D&A / capex / WC investment / other reinvestment | 21.5 / 30.2 / 3.0 / 5.4 |
| Net reinvestment / net borrowing | 17.0 / 6.0 |
| Terminal owner cash | $423.7bn |
| Reinvestment rate | 3.87% |
| \(g/\text{reinvestment rate}\) | 64.54% |
| Balance-sheet incremental return | 62.96% |
| Terminal value / present value | 6,239.5 / 2,566.5 |
| Operating equity value | $4,845.6bn |
| + Excess assets | 133.8 |
| Equity value | **$4,979.4bn** |
| Per share | **$205.40** |
| Net borrowing zero | $202.63 |
| \(r-100\) bp / \(r+100\) bp | $240.27 / $179.46 |
| P5 ratios held through terminal | $217.68 |

The terminal excess return rests on the same structural CUDA, network, distribution and integrated-scale moats, but the lower margin and price/mix path reflect erosion from multi-sourcing and customer bargaining power.

# O3 — Open-stack displacement

**Probability 16.0%. Value $50.18/share; $49.86 with net borrowing set to zero.**

Three of the six demand complexes become majority non-NVIDIA in P3 and four in P4. Price/mix declines accompany volume displacement; revenue troughs in P7 and then stabilizes.

### Segment drivers

| P | End | Hyperscale revenue | ACIE revenue | Edge revenue | Total |
|---:|---|---:|---:|---:|---:|
| 1 | 2027-11-09 | 245.4 (component) | 193.5 (component) | 33.0 (component) | 471.9 |
| 2 | 2028-11-09 | 251.8 (8% / −5%) | 202.2 (10% / −5%) | 34.7 (5% / 0%) | 488.7 |
| 3 | 2029-11-09 | 220.1 (−5% / −8%) | 182.0 (0% / −10%) | 35.7 (3% / 0%) | 437.8 |
| 4 | 2030-11-09 | 178.2 (−10% / −10%) | 147.3 (−8% / −12%) | 36.1 (2% / −1%) | 361.6 |
| 5 | 2031-11-09 | 150.9 (−8% / −8%) | 119.3 (−10% / −10%) | 36.4 (2% / −1%) | 306.6 |
| 6 | 2032-11-09 | 136.2 (−5% / −5%) | 104.3 (−7% / −6%) | 37.2 (2% / 0%) | 277.6 |
| 7 | 2033-11-09 | 130.8 (−2% / −2%) | 98.2 (−3% / −3%) | 37.9 (2% / 0%) | 266.8 |
| 8 | 2034-11-09 | 130.8 (0% / 0%) | 98.2 (0% / 0%) | 38.7 (2% / 0%) | 267.6 |
| 9 | 2035-11-09 | 132.1 (1% / 0%) | 99.1 (1% / 0%) | 39.4 (2% / 0%) | 270.6 |
| 10 | 2036-11-09 | 133.4 (1% / 0%) | 100.1 (1% / 0%) | 40.2 (2% / 0%) | 273.7 |

### Income schedule

| P | Revenue | GM | Gross profit | OpEx | Operating income / margin | Interest | Tax | Net income | SBC |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 471.9 | 70.0% | 330.3 | 47.2 | 283.1 / 60.0% | 1.5 | 47.9 | 233.8 | 14.2 |
| 2 | 488.7 | 65.0% | 317.6 | 58.6 | 259.0 / 53.0% | 2.1 | 43.7 | 213.2 | 14.7 |
| 3 | 437.8 | 60.0% | 262.7 | 61.3 | 201.4 / 46.0% | 2.4 | 35.8 | 163.1 | 12.3 |
| 4 | 361.6 | 55.0% | 198.9 | 54.2 | 144.7 / 40.0% | 2.4 | 25.6 | 116.7 | 9.4 |
| 5 | 306.6 | 52.0% | 159.4 | 49.1 | 110.4 / 36.0% | 2.2 | 20.6 | 87.7 | 7.4 |
| 6 | 277.6 | 50.0% | 138.8 | 47.2 | 91.6 / 33.0% | 2.1 | 17.0 | 72.5 | 6.1 |
| 7 | 266.8 | 49.0% | 130.7 | 45.4 | 85.4 / 32.0% | 2.0 | 16.7 | 66.7 | 5.6 |
| 8 | 267.6 | 48.0% | 128.4 | 46.8 | 81.6 / 30.5% | 2.0 | 15.9 | 63.7 | 5.4 |
| 9 | 270.6 | 48.0% | 129.9 | 48.7 | 81.2 / 30.0% | 2.0 | 15.8 | 63.4 | 5.4 |
| 10 | 273.7 | 48.0% | 131.4 | 49.3 | 82.1 / 30.0% | 2.0 | 16.0 | 64.1 | 5.5 |

### Owner-cash bridge

| P | Net income | +D&A | −Capex | −WC investment | −Other reinvestment | +Net borrowing | Owner cash | PV |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 233.8 | 6.1 | 16.5 | 10.8 | 14.2 | 12.4 | 210.9 | 192.9 |
| 2 | 213.2 | 8.3 | 14.7 | −2.2 | 14.7 | 6.6 | 201.1 | 168.3 |
| 3 | 163.1 | 9.2 | 10.9 | −16.4 | 8.8 | −2.1 | 167.0 | 127.9 |
| 4 | 116.7 | 8.3 | 7.2 | −17.1 | 3.6 | −5.1 | 126.1 | 88.4 |
| 5 | 87.7 | 7.1 | 5.5 | −9.1 | 1.5 | −3.2 | 93.6 | 60.0 |
| 6 | 72.5 | 6.1 | 5.0 | −4.3 | 1.4 | −1.4 | 75.1 | 44.1 |
| 7 | 66.7 | 5.6 | 5.1 | −2.4 | 1.3 | −0.5 | 67.7 | 36.4 |
| 8 | 63.7 | 5.4 | 5.4 | 0.1 | 1.3 | 0.5 | 62.8 | 30.9 |
| 9 | 63.4 | 5.4 | 5.4 | 0.3 | 1.4 | 0.6 | 62.3 | 28.0 |
| 10 | 64.1 | 5.5 | 5.5 | 0.3 | 1.4 | 0.6 | 63.0 | 25.9 |

P1 check: \(233.8+6.1-16.5-10.8-14.2+12.4=$210.9\) billion.

### Operating balance sheet

| P | NWC | Net fixed | Other operating | Invested capital | Debt | Operating equity |
|---:|---:|---:|---:|---:|---:|---:|
| 1 | 75.5 | 29.1 | 35.7 | 140.3 | 45.8 | 94.4 |
| 2 | 73.3 | 35.4 | 50.3 | 159.1 | 52.4 | 106.6 |
| 3 | 56.9 | 37.2 | 59.1 | 153.2 | 50.4 | 102.8 |
| 4 | 39.8 | 36.1 | 62.7 | 138.6 | 45.2 | 93.4 |
| 5 | 30.7 | 34.6 | 64.3 | 129.5 | 42.0 | 87.5 |
| 6 | 26.4 | 33.4 | 65.6 | 125.5 | 40.6 | 84.9 |
| 7 | 24.0 | 32.9 | 67.0 | 123.9 | 40.1 | 83.8 |
| 8 | 24.1 | 32.9 | 68.3 | 125.3 | 40.6 | 84.8 |
| 9 | 24.4 | 32.9 | 69.7 | 126.9 | 41.1 | 85.8 |
| 10 | 24.6 | 32.9 | 71.0 | 128.6 | 41.7 | 86.9 |

### Partition-rule tests

| P | Default | Cum. loss | C&N decline | Non-NVDA | C&N margin | NVIDIA | Platform revenue / %DC | Debt-neutral OCF margin | O4 | O3 | O1 |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 0 | 0.0 | 0.0% | 1 | 63.0% | 3 | 23.6 / 5.4% | 42.3% | 0 | 0 | 0 |
| 2 | 0 | 0.0 | 0.0% | 2 | 56.0% | 3 | 24.4 / 5.4% | 40.1% | 0 | 0 | 0 |
| 3 | 0 | 0.0 | 11.4% | 3 | 49.0% | 2 | 21.9 / 5.4% | 39.1% | 0 | 1 | 0 |
| 4 | 0 | 0.0 | 28.3% | 4 | 43.0% | 2 | 18.1 / 5.6% | 36.8% | 0 | 1 | 0 |
| 5 | 0 | 0.0 | 40.5% | 4 | 39.0% | 2 | 15.3 / 5.7% | 32.1% | 0 | 1 | 0 |
| 6 | 0 | 0.0 | 47.0% | 4 | 36.0% | 2 | 13.9 / 5.8% | 28.2% | 0 | 1 | 0 |
| 7 | 0 | 0.0 | 49.6% | 4 | 35.0% | 2 | 13.3 / 5.8% | 26.2% | 0 | 1 | 0 |
| 8 | 0 | 0.0 | 49.6% | 4 | 33.5% | 2 | 13.4 / 5.8% | 23.9% | 0 | 1 | 0 |
| 9 | 0 | 0.0 | 49.1% | 4 | 33.0% | 2 | 13.5 / 5.9% | 23.4% | 0 | 1 | 0 |
| 10 | 0 | 0.0 | 48.6% | 4 | 33.0% | 2 | 13.7 / 5.9% | 23.4% | 0 | 1 | 0 |

O3 is assigned at P4 after consecutive P3 and P4 passes. It does not satisfy O4 because no ecosystem-loss condition occurs.

### Terminal and valuation

| Item | O3 |
|---|---:|
| Terminal revenue | $273.7bn |
| Growth / gross / operating margin | 0% / 48% / 30% |
| D&A / capex / WC investment / other reinvestment | 5.5 / 5.5 / 0.0 / 1.4 |
| Net reinvestment / net borrowing | 1.4 / 0.5 |
| Terminal owner cash | $63.2bn |
| Reinvestment rate | 2.08% |
| \(g/\text{reinvestment rate}\) | 0% |
| Balance-sheet incremental return | 0% |
| Terminal value / present value | 680.0 / 279.7 |
| Operating equity value | $1,082.6bn |
| + Excess assets | 133.8 |
| Equity value | **$1,216.3bn** |
| Per share | **$50.18** |
| Net borrowing zero | $49.86 |
| \(r-100\) bp / \(r+100\) bp | $53.92 / $47.10 |
| P5 ratios held through terminal | $54.07 |

The residual business retains some switching friction and qualified distribution, supporting positive margins, but no terminal growth or excess return is assigned after the displacement mechanism has eroded the broader platform advantage.

# O4 — Financed overbuild

**Probability 10.5%. Value $31.29/share; $30.74 with net borrowing set to zero.**

Initial demand is followed by utilization, customer-monetization and financing failures. Cumulative modeled ecosystem losses reach the filed $108.5 billion maximum guarantee exposure, while C&N-proxy revenue falls more than 20% below peak in P3.

### Segment drivers

| P | End | Hyperscale revenue | ACIE revenue | Edge revenue | Total |
|---:|---|---:|---:|---:|---:|
| 1 | 2027-11-09 | 245.1 (component) | 177.0 (component) | 31.8 (component) | 453.8 |
| 2 | 2028-11-09 | 232.8 (0% / −5%) | 168.1 (0% / −5%) | 31.8 (0% / 0%) | 432.7 |
| 3 | 2029-11-09 | 148.4 (−25% / −15%) | 96.5 (−30% / −18%) | 27.2 (−10% / −5%) | 272.1 |
| 4 | 2030-11-09 | 77.2 (−35% / −20%) | 46.3 (−40% / −20%) | 21.9 (−15% / −5%) | 145.4 |
| 5 | 2031-11-09 | 55.6 (−20% / −10%) | 33.4 (−20% / −10%) | 18.8 (−10% / −5%) | 107.7 |
| 6 | 2032-11-09 | 52.8 (−5% / 0%) | 33.4 (0% / 0%) | 18.8 (0% / 0%) | 104.9 |
| 7 | 2033-11-09 | 55.4 (5% / 0%) | 36.0 (8% / 0%) | 19.3 (3% / 0%) | 110.8 |
| 8 | 2034-11-09 | 58.8 (6% / 0%) | 38.9 (8% / 0%) | 20.1 (4% / 0%) | 117.8 |
| 9 | 2035-11-09 | 61.7 (5% / 0%) | 41.2 (6% / 0%) | 20.7 (3% / 0%) | 123.6 |
| 10 | 2036-11-09 | 62.3 (1% / 0%) | 41.7 (1% / 0%) | 20.9 (1% / 0%) | 124.9 |

### Income schedule

| P | Revenue | GM | Gross profit | OpEx | Operating income / margin | Interest | Tax | Net income | SBC |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 453.8 | 69.0% | 313.1 | 49.9 | 263.2 / 58.0% | 1.5 | 44.5 | 217.3 | 13.6 |
| 2 | 432.7 | 55.0% | 238.0 | 77.9 | 160.1 / 37.0% | 2.1 | 26.9 | 131.2 | 13.0 |
| 3 | 272.1 | 45.0% | 122.4 | 54.4 | 68.0 / 25.0% | 2.8 | 11.7 | 53.5 | 7.6 |
| 4 | 145.4 | 48.0% | 69.8 | 27.6 | 42.2 / 29.0% | 3.2 | 7.0 | 32.0 | 3.6 |
| 5 | 107.7 | 52.0% | 56.0 | 18.3 | 37.7 / 35.0% | 2.9 | 6.6 | 28.2 | 2.4 |
| 6 | 104.9 | 55.0% | 57.7 | 16.8 | 40.9 / 39.0% | 2.8 | 7.2 | 30.8 | 2.1 |
| 7 | 110.8 | 57.0% | 63.1 | 16.6 | 46.5 / 42.0% | 2.8 | 8.7 | 35.0 | 2.0 |
| 8 | 117.8 | 58.0% | 68.3 | 17.7 | 50.6 / 43.0% | 2.8 | 9.6 | 38.3 | 2.0 |
| 9 | 123.6 | 58.5% | 72.3 | 18.5 | 53.8 / 43.5% | 2.8 | 10.2 | 40.8 | 2.0 |
| 10 | 124.9 | 59.0% | 73.7 | 18.7 | 54.9 / 44.0% | 2.8 | 10.4 | 41.7 | 1.9 |

### Owner-cash bridge

| P | Net income | +D&A | −Capex | −WC investment | −Other reinvestment | +Net borrowing | Owner cash | PV |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 217.3 | 5.9 | 22.7 | 8.0 | 10.0 | 12.2 | 194.7 | 178.2 |
| 2 | 131.2 | 8.7 | 21.6 | 5.3 | 26.0 | 15.6 | 102.5 | 85.8 |
| 3 | 53.5 | 8.2 | 5.4 | −18.0 | 40.8 | 7.1 | 40.5 | 31.0 |
| 4 | 32.0 | 5.8 | 1.5 | −30.8 | 14.5 | −7.2 | 45.3 | 31.8 |
| 5 | 28.2 | 4.3 | 1.6 | −11.9 | 5.4 | −3.2 | 34.1 | 21.9 |
| 6 | 30.8 | 3.7 | 2.1 | −3.6 | 2.1 | −1.1 | 32.8 | 19.3 |
| 7 | 35.0 | 3.3 | 2.4 | −0.3 | 1.1 | 0.0 | 35.1 | 18.8 |
| 8 | 38.3 | 3.3 | 2.8 | −0.3 | 0.8 | 0.0 | 38.3 | 18.8 |
| 9 | 40.8 | 3.3 | 3.1 | 0.0 | 0.6 | 0.1 | 40.5 | 18.2 |
| 10 | 41.7 | 3.4 | 3.1 | −0.5 | 0.6 | 0.0 | 41.8 | 17.2 |

P1 check: \(217.3+5.9-22.7-8.0-10.0+12.2=$194.7\) billion.

The cumulative-loss test and cash reinvestment do not match period-for-period because the former measures recognized economic loss while the latter measures cash support and operating investment; the path converges on the same filed exposure envelope.

### Operating balance sheet

| P | NWC | Net fixed | Other operating | Invested capital | Debt | Operating equity |
|---:|---:|---:|---:|---:|---:|---:|
| 1 | 72.6 | 35.5 | 31.5 | 139.6 | 45.6 | 94.0 |
| 2 | 77.9 | 48.5 | 57.5 | 183.8 | 61.1 | 122.7 |
| 3 | 59.9 | 45.7 | 98.3 | 203.9 | 68.2 | 135.7 |
| 4 | 29.1 | 41.4 | 112.9 | 183.3 | 61.0 | 122.4 |
| 5 | 17.2 | 38.7 | 118.2 | 174.2 | 57.7 | 116.4 |
| 6 | 13.6 | 37.1 | 120.3 | 171.1 | 56.7 | 114.4 |
| 7 | 13.3 | 36.2 | 121.4 | 171.0 | 56.6 | 114.3 |
| 8 | 13.0 | 35.8 | 122.3 | 171.0 | 56.6 | 114.4 |
| 9 | 13.0 | 35.5 | 122.9 | 171.4 | 56.8 | 114.6 |
| 10 | 12.5 | 35.3 | 123.5 | 171.3 | 56.7 | 114.5 |

### Partition-rule tests

| P | Default | Cum. loss | C&N decline | Non-NVDA | C&N margin | NVIDIA | Platform revenue / %DC | Debt-neutral OCF margin | O4 | O3 | O1 |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 0 | 10.0 | 0.0% | 1 | 60.0% | 3 | 18.2 / 4.3% | 40.5% | 0 | 0 | 0 |
| 2 | 0 | 35.0 | 5.0% | 1 | 39.0% | 3 | 17.3 / 4.3% | 20.5% | 0 | 0 | 0 |
| 3 | 0 | 75.0 | 42.0% | 2 | 27.0% | 3 | 10.9 / 4.4% | 13.1% | 1 | 0 | 0 |
| 4 | 0 | 95.0 | 70.7% | 2 | 31.0% | 3 | 5.8 / 4.7% | 37.9% | 1 | 0 | 0 |
| 5 | 0 | 105.0 | 78.9% | 2 | 37.0% | 3 | 4.3 / 4.8% | 36.9% | 1 | 0 | 0 |
| 6 | 0 | 107.0 | 79.6% | 2 | 41.0% | 3 | 4.2 / 4.9% | 34.5% | 1 | 0 | 0 |
| 7 | 0 | 108.0 | 78.3% | 2 | 44.0% | 3 | 4.4 / 4.8% | 33.7% | 1 | 0 | 0 |
| 8 | 0 | 108.5 | 76.9% | 2 | 45.0% | 3 | 4.7 / 4.8% | 34.4% | 1 | 0 | 0 |
| 9 | 0 | 108.5 | 75.6% | 2 | 45.5% | 3 | 4.9 / 4.8% | 34.5% | 1 | 0 | 0 |
| 10 | 0 | 108.5 | 75.4% | 2 | 46.0% | 3 | 5.0 / 4.8% | 35.3% | 1 | 0 | 0 |

O4 is assigned at P3, when cumulative losses exceed $15.1485 billion and C&N-proxy revenue is 42% below peak. O3 does not pass because fewer than three complexes are majority non-NVIDIA.

### Terminal and valuation

| Item | O4 |
|---|---:|
| Terminal revenue | $124.9bn |
| Growth / gross / operating margin | 0% / 59% / 44% |
| D&A / capex / WC investment / other reinvestment | 3.4 / 3.1 / 0.0 / 0.6 |
| Net reinvestment / net borrowing | 0.4 / 0.1 |
| Terminal owner cash | $41.5bn |
| Reinvestment rate | 0.85% |
| \(g/\text{reinvestment rate}\) | 0% |
| Balance-sheet incremental return | 0% |
| Terminal value / present value | 446.6 / 183.7 |
| Operating equity value | $624.7bn |
| + Excess assets | 133.8 |
| Equity value | **$758.4bn** |
| Per share | **$31.29** |
| Net borrowing zero | $30.74 |
| \(r-100\) bp / \(r+100\) bp | $33.57 / $29.44 |
| P5 ratios held through terminal | $28.41 |

Residual CUDA switching and distribution support recovery margins on a much smaller revenue base. No terminal growth or excess incremental return is assigned.

# O5 — Solvency break

**Probability 0.5%. Reported value $0/share after the common-equity floor.**

Because this outcome is defined by default, restructuring or liquidation, it is valued from pre-event common receipts and recovery rather than ten years of operating statements.

| Period | End | Common receipt / funding | Default test | Recovery |
|---:|---|---:|---:|---:|
| 1 | 2027-11-09 | $0 | 0 | — |
| 2 | 2028-11-09 | **−$20.0bn owner funding (J)** | 1 | $0 |
| Post-event | — | — | Assigned to O5 | **$0 common recovery (J)** |

\[
\text{Unfloored value}
=\frac{-20}{1.0929^2}
=-\$16.744\text{bn}
\]

The representative path assumes incremental lenders stop funding once the default mechanism becomes observable. Owners fund the modeled shortfall at \(r\), with no share issuance. Filed financial assets are consumed by senior debt, contractual commitments, guarantees and restructuring claims; they are therefore not added again as excess assets. The common-equity floor binds:

- Unfloored: **−$0.69/share**.
- Reported: **$0.00/share**.
- Net-borrowing-zero and ±100 bp sensitivities: **$0 after the floor**.

## Terminal comparison and limitations

| ID | P10 growth | Terminal growth | Terminal margin | Reinvestment rate | \(g/\)reinvestment | Balance-sheet return | \(r\) |
|---|---:|---:|---:|---:|---:|---:|---:|
| O1 | 3.99% | 3.0% | 62.3% | 3.19% | 93.96% | 91.23% | 9.29% |
| O2 | 1.53% | 2.5% | 51.0% | 3.87% | 64.54% | 62.96% | 9.29% |
| O3 | 1.15% | 0% | 30.0% | 2.08% | 0% | 0% | 9.29% |
| O4 | 1.00% | 0% | 44.0% | 0.85% | 0% | 0% | 9.29% |

P10 growth is within approximately two points of terminal growth in every outcome. O1 and O2’s high returns are possible partly because NVIDIA expenses R&D and uses suppliers’ manufacturing capital; those features also make accounting invested capital an incomplete measure. Their terminal values are consequently highly sensitive to the durability of CUDA, ecosystem and distribution barriers.

The principal unresolved model limitations are:

- NVIDIA discloses revenue by customer type but not units, ASPs, segment assets or unit manufacturing economics. Volume/price splits are judgments.
- Management’s FY2028 outlook is preliminary and not supported by a disclosed contractual backlog of comparable size.
- Q3 FY2027 results and the November 9 balance sheet were unavailable, requiring the post-July stub.
- The amount and recovery timing of customer-support assets, guarantees and commitments are not disclosed sufficiently to model instrument by instrument.
- The owner-cash schedules assume internally developed software and R&D remain expensed. Capitalizing them would raise invested capital and lower measured RONIC, but would not change owner cash if done consistently.
- O1 and O2 terminal values depend on structural moats continuing beyond P10. Their end conditions remain software portability, rival ecosystem scale, equalized distribution access and customer-designed alternatives achieving comparable full-stack economics.

The probability-weighted scenario value is:

\[
0.32(483.8437)+0.41(205.4032)+0.16(50.1793)+0.105(31.2858)+0.005(0)
=\boxed{\$250.36\text{ per share}}
\]

This is a probability-weighted scenario value, not a statistical expectation. The probabilities remain the evidence-based judgments fixed in Weigh; no probability changed because of a valuation result.

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | Platform compounds | 32.0% | **$483.84** |
| O2 | Contested standard | 41.0% | **$205.40** |
| O3 | Open-stack displacement | 16.0% | **$50.18** |
| O4 | Financed overbuild | 10.5% | **$31.29** |
| O5 | Solvency break | 0.5% | **$0.00** |