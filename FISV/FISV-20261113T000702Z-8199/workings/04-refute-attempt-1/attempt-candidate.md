# Fiserv refutation

All amounts are USD millions except per-share values. Valuation date remains November 12, 2026. Sources were retrieved or rechecked on November 12, 2026 between 19:05 and 19:13 CST.

## Findings

Three supported corrections increase the probability-weighted value from **$96.48 to $101.27 per share**. The five outcomes and their probabilities remain unchanged.

### R1 — Advance reinvestment was materially overstated

The model treated owner-funded merchant and settlement advances as a recurring percentage of total revenue. That makes the advance asset grow indefinitely without reference to its filed balance.

At September 30, 2026:

- Net merchant advances were $350.
- Settlement-anticipation advances were $1,004.
- Foreign lines specifically funding those settlement advances were $641.
- Therefore, owner-funded advances were a derived **$713 = $350 + $1,004 − $641**.

The comparable December 2025 balance was **$1,025 = $564 + $1,223 − $762**, meaning owner-funded advances actually declined $312 during the first nine months. The cash-flow statement similarly reports $804 of merchant originations, $923 of repayments and sales, and a $108 release of settlement-anticipation advances. Merchant advances generally collect in six to twelve months, settlement advances mostly within 30 days, and Fiserv sold $293 of merchant receivables to third parties during the nine months. These facts establish a revolving operating asset, not an annual expense proportional to total revenue. [Fiserv Q3 2026 10-Q, Note 1, “Prepaid Expenses and Other Current Assets,” pp. 6–8; cash flows pp. 4–5; Note 10, “Foreign Lines of Credit,” pp. 22–24](https://www.sec.gov/Archives/edgar/data/798354/000079835426000042/fisv-20260930.htm).

I replaced the unsupported flow with:

\[
A_t=6.978114\%\times\text{Merchant revenue}_t
\]

\[
\text{Other reinvestment}_t=A_t-A_{t-1}+\text{identified Elevate cash costs}_t
\]

The 6.978114% is derived from $713 divided by the model’s $10,217.66 FY2026 Merchant revenue base. Holding this funded-asset ratio constant is a judgment, but it is tied to the filed asset and segment driver. Elevate costs remain separately included.

Terminal other reinvestment changes from $1,108.5/$670.0/$721.5/$210.2 in O1–O4 to **$29.5/$15.9/$6.3/$3.5**. Sequential per-share effects are:

- O1: **+$9.20**
- O2: **+$6.06**
- O3: **+$5.57**
- O4: **+$2.24**
- O5: **$0.00**
- Weighted: **+$6.22**

### R2 — The $45 million excess asset was unavailable cash

Research deducted the $500 minimum operating balance from total cash of $545. The 10-Q, however, says only **$193** was available and **$352** was unavailable because it related to settlement advances, regulated entities, cash in transit, or joint ventures unable to fund operations outside the relevant entity without approval.

Because the stated $500 operating minimum already exceeds available cash, excess assets are **zero**, not $45. [Fiserv Q3 2026 10-Q, Item 2, “Cash and Cash Equivalents,” p. 52](https://www.sec.gov/Archives/edgar/data/798354/000079835426000042/fisv-20260930.htm).

This also changes:

\[
IC_0=26{,}422+21{,}084-0=47{,}506
\]

\[
L=26{,}422/47{,}506=55.61823770\%
\]

The prior values were $47,461 and 55.67097196%. Sequential effects are approximately **−$0.08 per share** in O1–O4 and **−$0.08 weighted**. O5’s unfloored value falls by $0.08, but its reported value remains zero because the equity floor binds.

### R3 — O3’s terminal growth became unsupported after R1

Before R1, O3’s deliberately high “other reinvestment” held its modeled new-capital return below `r`. Once that unsupported flow is removed, retaining 1.5% terminal growth produces a return well above `r`.

The research-stage Merchant moat is explicitly time-boxed to merchant contracts, devices and workflow cycles. It cannot support terminal excess returns. Financial’s structural switching-cost moat does not protect the O3 mechanism, which assumes continuing Financial stagnation.

I therefore reduced O3 terminal growth from 1.5% to the maximum derived growth at which both terminal return tests do not exceed `r`:

- Revised `g`: **0.5365201613%**
- Flow return on new capital: **9.510000%**
- Incremental NOPAT/invested capital: **9.459249%**
- `r`: **9.510000%**

This remains within approximately two percentage points of O3’s 2.1% period-10 revenue growth. Its sequential effect is **−$6.10 on O3** and **−$1.34 weighted**.

### Arithmetic and model-structure tests that held

The following were independently reconstructed without using the printed model totals:

- O1–O5 modeled values reproduce as $130.452986, $96.097924, $100.493803, $40.274457 and $0.
- The modeled weighted value reproduces as $96.475054.
- Every operating balance sheet balances exactly; maximum identity error was zero.
- Discount factors, period-end timing, terminal-value formulas and the common-equity floor reproduce.
- Probabilities total exactly 1.00.
- Treasury 5.10% plus Damodaran ERP 4.41% reproduces `r = 9.51%`. [U.S. Treasury, “Daily Treasury Par Yield Curve Rates,” November 12 row and 10-year column](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value=2026&type=daily_treasury_yield_curve); [Damodaran, “Equity Risk Premiums,” November 1, 2026 update](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm).
- The TTM baseline and owner-cash bridge reproduce.
- Period-1 revenue, margins, D&A, capex and tax inputs remain consistent with the cited guidance or their disclosed outcome mechanisms.
- The five outcomes remain mutually exclusive: the four operating combinations cover the two segment-recovery axes, while formal restructuring supersedes those outcomes through O5. Probability rationales remain present and consistent with the evidence.
- No Fiserv filing or company release published after the valuation timestamp was found. The latest listed release was November 3 and the latest filing was the November 4 10-Q. [Fiserv investor-relations news releases](https://investors.fiserv.com/news-events/news-releases); [Fiserv SEC filings](https://investors.fiserv.com/financial-information/sec-filings).

### Remaining unresolved terminal-return issue

After R1, O1 and O2 show new-capital returns of approximately 59% and 38%. The structural Financial switching-cost moat remains supported by multi-year processing contracts, $558 of capitalized conversion or implementation costs, and operational migration difficulty. [Fiserv 2025 10-K, Business, p. 1; Note 3, “Contract Costs,” pp. 63–64](https://www.sec.gov/Archives/edgar/data/798354/000079835426000009/fi-20251231.htm).

However, Fiserv expressly does not report segment assets or allocate capital to reportable segments. Financial represents approximately 42% of O1 and 52% of O2 terminal adjusted revenue, so the available evidence cannot demonstrate how much consolidated incremental return that moat carries. [Fiserv 2025 10-K, Note 20, segment footnote (2), p. 91](https://www.sec.gov/Archives/edgar/data/798354/000079835426000009/fi-20251231.htm).

I did not invent additional reinvestment or reduce O1/O2 growth without evidence. This remains an unapplied, material limitation.

# Corrections

## Corrected constants

`r = 9.5100% = 5.1000% Treasury on 2026-11-12 + 4.4100% Damodaran ERP dated 2026-11-01`; valuation date 2026-11-12; diluted shares 533.847720 million; financing debt $26,422; excess assets **$0**; opening invested capital **$47,506**; `L = 55.61823770%`; schedules are USD millions.

The security remains Fiserv, Inc. common stock, $0.01 par value, ticker FISV, listed on Nasdaq. [Fiserv Q3 2026 10-Q, cover](https://www.sec.gov/Archives/edgar/data/798354/000079835426000042/fisv-20260930.htm).

## Independently recomputed TTM baseline

| Line | FY2025 | 9M 2026 | 9M 2025 | TTM |
|---|---:|---:|---:|---:|
| Revenue | 21,193 | 15,515 | 15,909 | **20,799** |
| Net income attributable to Fiserv | 3,480 | (4,743) | 2,669 | **(3,932)** |
| Operating D&A | 3,161 | 2,518 | 2,358 | **3,321** |
| Capex | 1,763 | 1,438 | 1,321 | **1,880** |
| Working-capital investment | 9 | 959 | 710 | **258** |
| Advance reinvestment | 636 | (227) | 614 | **(205)** |
| Acquisition reinvestment | 820 | 0 | 369 | **451** |
| Total other reinvestment | 1,456 | (227) | 983 | **246** |
| Net borrowing | 2,179 | (2,066) | 3,570 | **(3,457)** |

Sources: [Fiserv 2025 10-K, Consolidated Statements of Income and Cash Flows, pp. 47–51](https://www.sec.gov/Archives/edgar/data/798354/000079835426000009/fi-20251231.htm); [Fiserv Q3 2026 10-Q, statements pp. 1–5](https://www.sec.gov/Archives/edgar/data/798354/000079835426000042/fisv-20260930.htm).

The company-adjustment mapping also reproduces:

\[
\text{Normalized common NI}= -3{,}932+6{,}641=2{,}709
\]

\[
2{,}709+3{,}321-1{,}880-258-246=3{,}646
\]

\[
3{,}646-3{,}457=189
\]

Thus normalized owner cash is a derived **$3,646 before borrowing and $189 after net borrowing**. TTM SBC was $400 and remains expensed.

## Period-1 retest

The corrections do not alter period-1 revenue, operating-margin, D&A, capex or tax assumptions. They alter other reinvestment, net borrowing, interest after period 1 and owner cash.

| Metric | O1 / O2 / O3 / O4 / O5 | Company guidance or latest run rate |
|---|---|---|
| Adjusted revenue | 20,574.5 / 19,955.3 / 20,330.5 / 19,541.4 / 18,862.2 | Derived FY2026 adjusted-revenue range 19,506.9–19,705.0; Q3 annualized 19,408 |
| Adjusted operating margin | 32.5% / 31.8% / 31.5% / 29.0% / 3.0% | FY2026 guide 31.0%–31.5%; Q3 31.2% |
| Capex | 1,866.2 / 1,866.9 / 1,954.0 / 2,091.6 / 2,420.6 | High-single-digit target; Q3 annualized 1,928 |
| Operating D&A | 3,512.8 / 3,413.7 / 3,473.7 / 3,346.5 / 3,227.4 | No formal total-D&A guide; Q3 annualized 3,412 |
| Tax rate | 19.5% in O1–O4; 0% benefit in O5 | FY2026 adjusted rate 19.5% |

Fiserv’s forward reconciliation gives adjusted-revenue growth of negative 1.5% to negative 0.5% and organic growth of negative 1% to zero. [Fiserv Q3 2026 release, pp. 14–16](https://www.sec.gov/Archives/edgar/data/798354/000079835426000039/fisvq326earningsrelease.htm).

Corrected period-1 bridges:

| Outcome | Owner-cash bridge |
|---|---|
| O1 | 3,209.76 + 3,512.77 − 1,866.16 − 175.64 − 448.42 − 568.72 = **3,663.59** |
| O2 | 2,969.21 + 3,413.69 − 1,866.86 − 106.68 − 455.21 − 547.81 = **3,406.34** |
| O3 | 2,993.57 + 3,473.72 − 1,953.97 − 173.69 − 498.42 − 471.44 = **3,369.77** |
| O4 | 2,443.01 + 3,346.52 − 2,091.58 − 0 − 499.04 − 420.42 = **2,778.49** |
| O5 | (2,007.26) + 3,227.41 − 2,420.55 − 201.71 − 201.71 + 0 = **(1,603.83)** |

## Corrected valuation summary

| Outcome | PV explicit cash | PV terminal | Equity value | Per share | Net borrowing set to zero |
|---|---:|---:|---:|---:|---:|
| O1 Converged renewal | 34,220.9 | 40,287.3 | 74,508.1 | **$139.57** | $139.59 |
| O2 Core-led recovery | 27,393.5 | 27,098.9 | 54,492.3 | **$102.07** | $102.36 |
| O3 Commerce-led recovery | 28,667.6 | 24,652.8 | 53,320.4 | **$99.88** | $100.15 |
| O4 Dual erosion | 14,356.3 | 8,295.0 | 22,651.3 | **$42.43** | $43.16 |
| O5 Balance-sheet break | (5,906.5) before floor | — | Negative before floor | **$0.00** | $0.00 |

The zero-borrow values exceed the policy-borrowing values slightly because the corrected schedules require large early debt repayments; setting net borrowing to zero also removes those repayments.

## Corrected operating schedules

### O1 Converged renewal

| P | End | Revenue | Policy op. income | Interest | NI common | D&A | Capex | WC | Other | Net borrowing | Owner cash | Ending debt | Ending IC |
|---:|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2027-11-12 | 21,954.81 | 5,322.02 | 1,321.10 | 3,209.76 | 3,512.77 | 1,866.16 | 175.64 | 448.42 | (568.72) | 3,663.59 | 25,853.28 | 46,483.45 |
| 2 | 2028-11-12 | 23,070.62 | 6,095.29 | 1,357.30 | 3,778.86 | 3,506.73 | 1,914.86 | 184.56 | 403.30 | (558.41) | 4,224.45 | 25,294.86 | 45,479.44 |
| 3 | 2029-11-12 | 24,193.51 | 6,919.44 | 1,391.22 | 4,382.84 | 3,483.86 | 1,959.67 | 193.55 | 302.96 | (571.58) | 4,838.94 | 24,723.28 | 44,451.76 |
| 4 | 2030-11-12 | 25,264.18 | 7,775.23 | 1,359.78 | 5,055.57 | 3,410.66 | 2,021.13 | 202.11 | 52.06 | (631.46) | 5,559.46 | 24,091.82 | 43,316.40 |
| 5 | 2031-11-12 | 26,323.17 | 8,398.51 | 1,325.05 | 5,574.88 | 3,290.40 | 2,105.85 | 210.59 | 50.59 | (513.56) | 5,984.68 | 23,578.26 | 42,393.03 |
| 6 | 2032-11-12 | 27,340.28 | 8,900.86 | 1,296.80 | 5,993.53 | 3,144.13 | 2,187.22 | 218.72 | 48.52 | (383.58) | 6,299.62 | 23,194.67 | 41,703.36 |
| 7 | 2033-11-12 | 28,305.33 | 9,262.96 | 1,275.71 | 6,295.78 | 2,972.06 | 2,264.43 | 254.75 | 45.85 | (226.39) | 6,476.43 | 22,968.29 | 41,296.32 |
| 8 | 2034-11-12 | 29,219.85 | 9,580.51 | 1,263.26 | 6,556.02 | 2,775.89 | 2,337.59 | 262.98 | 42.59 | (73.82) | 6,614.93 | 22,894.46 | 41,163.59 |
| 9 | 2035-11-12 | 30,086.82 | 9,881.99 | 1,259.20 | 6,796.97 | 2,617.55 | 2,406.95 | 300.87 | 38.75 | 71.76 | 6,739.71 | 22,966.22 | 41,292.60 |
| 10 | 2036-11-12 | 30,898.69 | 10,103.02 | 1,263.14 | 6,968.06 | 2,471.90 | 2,471.90 | 308.99 | 34.38 | 190.98 | 6,815.67 | 23,157.19 | 41,635.97 |

### O2 Core-led recovery

| P | End | Revenue | Policy op. income | Interest | NI common | D&A | Capex | WC | Other | Net borrowing | Owner cash | Ending debt | Ending IC |
|---:|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2027-11-12 | 21,335.59 | 5,022.81 | 1,321.10 | 2,969.21 | 3,413.69 | 1,866.86 | 106.68 | 455.21 | (547.81) | 3,406.34 | 25,874.19 | 46,521.06 |
| 2 | 2028-11-12 | 21,687.60 | 5,505.63 | 1,358.40 | 3,306.94 | 3,318.20 | 1,886.82 | 108.44 | 400.00 | (513.32) | 3,716.56 | 25,360.87 | 45,598.12 |
| 3 | 2029-11-12 | 22,051.58 | 5,963.74 | 1,394.85 | 3,621.24 | 3,219.53 | 1,896.44 | 110.26 | 300.00 | (507.70) | 4,026.38 | 24,853.17 | 44,685.28 |
| 4 | 2030-11-12 | 22,448.36 | 6,443.66 | 1,366.92 | 3,999.40 | 3,120.32 | 1,908.11 | 112.24 | 3.59 | (609.79) | 4,485.99 | 24,243.38 | 43,588.90 |
| 5 | 2031-11-12 | 22,886.49 | 6,819.76 | 1,333.39 | 4,322.79 | 2,975.24 | 1,945.35 | 137.32 | 7.22 | (492.42) | 4,715.72 | 23,750.96 | 42,703.55 |
| 6 | 2032-11-12 | 23,365.64 | 7,108.95 | 1,306.30 | 4,572.41 | 2,803.88 | 1,986.08 | 140.19 | 10.94 | (370.79) | 4,868.29 | 23,380.17 | 42,036.88 |
| 7 | 2033-11-12 | 23,833.29 | 7,288.10 | 1,285.91 | 4,729.81 | 2,621.66 | 2,025.83 | 143.00 | 11.10 | (245.68) | 4,925.86 | 23,134.49 | 41,595.15 |
| 8 | 2034-11-12 | 24,309.44 | 7,446.55 | 1,272.40 | 4,865.43 | 2,430.94 | 2,066.30 | 170.17 | 12.77 | (101.06) | 4,946.07 | 23,033.42 | 41,413.44 |
| 9 | 2035-11-12 | 24,782.71 | 7,604.00 | 1,266.84 | 4,993.96 | 2,230.44 | 2,106.53 | 173.48 | 13.75 | 35.21 | 4,965.86 | 23,068.64 | 41,476.75 |
| 10 | 2036-11-12 | 25,263.41 | 7,713.22 | 1,268.78 | 5,078.48 | 2,021.07 | 2,147.39 | 176.84 | 15.55 | 177.26 | 4,937.03 | 23,245.90 | 41,795.46 |

### O3 Commerce-led recovery

| P | End | Revenue | Policy op. income | Interest | NI common | D&A | Capex | WC | Other | Net borrowing | Owner cash | Ending debt | Ending IC |
|---:|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2027-11-12 | 21,710.74 | 5,053.30 | 1,321.10 | 2,993.57 | 3,473.72 | 1,953.97 | 173.69 | 498.42 | (471.44) | 3,369.77 | 25,950.56 | 46,658.36 |
| 2 | 2028-11-12 | 22,441.26 | 5,491.82 | 1,362.40 | 3,292.32 | 3,411.07 | 1,974.83 | 179.53 | 453.30 | (446.84) | 3,648.88 | 25,503.71 | 45,854.95 |
| 3 | 2029-11-12 | 23,214.10 | 6,068.71 | 1,402.70 | 3,697.87 | 3,342.83 | 1,996.41 | 185.71 | 352.96 | (449.26) | 4,056.36 | 25,054.46 | 45,047.20 |
| 4 | 2030-11-12 | 24,021.09 | 6,682.07 | 1,378.00 | 4,178.21 | 3,266.87 | 2,041.79 | 192.17 | 52.06 | (545.53) | 4,613.52 | 24,508.93 | 44,066.35 |
| 5 | 2031-11-12 | 24,854.42 | 7,189.25 | 1,347.99 | 4,602.17 | 3,181.37 | 2,112.63 | 198.84 | 50.59 | (455.69) | 4,965.80 | 24,053.24 | 43,247.03 |
| 6 | 2032-11-12 | 25,659.17 | 7,584.53 | 1,322.93 | 4,933.84 | 3,079.10 | 2,181.03 | 205.27 | 48.52 | (358.34) | 5,219.78 | 23,694.90 | 42,602.75 |
| 7 | 2033-11-12 | 26,446.00 | 7,859.05 | 1,303.22 | 5,165.88 | 2,909.06 | 2,247.91 | 211.57 | 45.85 | (224.55) | 5,345.07 | 23,470.35 | 42,199.02 |
| 8 | 2034-11-12 | 27,197.36 | 8,097.07 | 1,290.87 | 5,363.30 | 2,719.74 | 2,311.78 | 217.58 | 42.59 | (82.20) | 5,428.89 | 23,388.15 | 42,051.22 |
| 9 | 2035-11-12 | 27,857.82 | 8,306.98 | 1,286.35 | 5,532.37 | 2,507.20 | 2,367.91 | 222.86 | 35.43 | 66.19 | 5,479.56 | 23,454.34 | 42,170.23 |
| 10 | 2036-11-12 | 28,431.97 | 8,433.36 | 1,289.99 | 5,629.05 | 2,274.56 | 2,416.72 | 227.46 | 28.57 | 221.46 | 5,452.33 | 23,675.80 | 42,568.41 |

### O4 Dual erosion

| P | End | Revenue | Policy op. income | Interest | NI common | D&A | Capex | WC | Other | Net borrowing | Owner cash | Ending debt | Ending IC |
|---:|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2027-11-12 | 20,915.78 | 4,368.88 | 1,321.10 | 2,443.01 | 3,346.52 | 2,091.58 | 0 | 499.04 | (420.42) | 2,778.49 | 26,001.58 | 46,750.09 |
| 2 | 2028-11-12 | 20,727.23 | 4,178.92 | 1,365.08 | 2,240.70 | 3,212.72 | 2,072.72 | 0 | 492.88 | (359.92) | 2,527.91 | 25,641.66 | 46,102.97 |
| 3 | 2029-11-12 | 20,540.68 | 3,992.59 | 1,410.29 | 2,042.66 | 3,081.10 | 2,054.07 | 0 | 392.95 | (352.67) | 2,324.07 | 25,289.00 | 45,468.89 |
| 4 | 2030-11-12 | 20,451.86 | 3,924.63 | 1,390.89 | 1,991.42 | 2,965.52 | 2,045.19 | 0 | 296.51 | (346.96) | 2,268.28 | 24,942.04 | 44,845.07 |
| 5 | 2031-11-12 | 20,458.83 | 3,856.56 | 1,371.81 | 1,952.72 | 2,864.24 | 2,045.88 | 0 | 200.00 | (343.92) | 2,227.16 | 24,598.12 | 44,226.72 |
| 6 | 2032-11-12 | 20,503.96 | 3,796.22 | 1,352.90 | 1,919.97 | 2,665.51 | 2,050.40 | 0 | 1.39 | (341.35) | 2,192.36 | 24,256.77 | 43,612.99 |
| 7 | 2033-11-12 | 20,606.48 | 3,746.94 | 1,334.12 | 1,895.82 | 2,472.78 | 2,060.65 | 0 | 3.48 | (227.28) | 2,077.19 | 24,029.49 | 43,204.33 |
| 8 | 2034-11-12 | 20,709.51 | 3,772.79 | 1,321.62 | 1,926.07 | 2,278.05 | 2,070.95 | 0 | 3.50 | (113.24) | 2,016.43 | 23,916.25 | 43,000.74 |
| 9 | 2035-11-12 | 20,813.06 | 3,798.80 | 1,315.39 | 1,951.49 | 2,081.31 | 2,081.31 | 0 | 3.51 | 1.95 | 1,949.93 | 23,918.21 | 43,004.25 |
| 10 | 2036-11-12 | 20,917.12 | 3,783.15 | 1,315.50 | 1,938.98 | 1,882.54 | 2,091.71 | 0 | 3.53 | 118.30 | 1,844.58 | 24,036.51 | 43,216.95 |

### O5 Balance-sheet break

| P | End | Revenue | NI common | Owner cash | PV owner cash | Ending debt | Ending IC |
|---:|---|---:|---:|---:|---:|---:|---:|
| 1 | 2027-11-12 | 20,171.32 | (2,007.26) | (1,603.83) | (1,464.55) | 26,422.00 | 47,102.57 |
| 2 | 2028-11-12 | 18,759.33 | (2,618.39) | (2,243.20) | (1,870.51) | 26,422.00 | 46,727.39 |
| 3 | 2029-11-12 | 16,883.40 | (3,714.72) | (3,377.05) | (2,571.44) | 26,422.00 | 46,389.72 |

The corrected unfloored value is **negative $11.06 per share**, versus negative $10.98 modeled. The $0 common-equity floor still binds.

## Corrected terminal economics

| Outcome | `g` | Revenue | Margin | D&A | Capex | WC | Other | Net investment | Net borrowing | Owner cash | Flow RONC | Incremental RONC |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| O1 | 2.5000% | 31,671.2 | 35.5% | 2,533.7 | 2,533.7 | 316.7 | 29.5 | 346.2 | 192.6 | 7,005.2 | 59.07% | 57.63% |
| O2 | 2.0000% | 25,768.7 | 33.5% | 2,061.5 | 2,190.3 | 180.4 | 15.9 | 325.1 | 180.8 | 5,048.1 | 38.24% | 37.49% |
| O3 | **0.5365%** | 28,584.5 | 32.5% | 2,286.8 | 2,429.7 | 228.7 | 6.3 | 377.9 | 210.2 | 5,487.4 | **9.51%** | **9.46%** |
| O4 | 0.5000% | 21,021.7 | 20.5% | 1,892.0 | 2,102.2 | 0 | 3.5 | 213.8 | 118.9 | 1,853.9 | 7.03% | 6.99% |

Holding each pre-fade period’s ratios indefinitely reproduced the original sensitivities and gives the corrected sensitivities below:

| Outcome | Original pre-fade sensitivity | Corrected pre-fade sensitivity | Pre-fade growth |
|---|---:|---:|---:|
| O1 | $157.67 | $166.48 | 3.8794% |
| O2 | $102.09 | $107.55 | 2.0983% |
| O3 | $123.36 | $128.45 | 3.2761% |
| O4 | $44.16 | $46.27 | 0.0343% |

These remain sensitivities, not selected values.

The complete reproducible decimal calculation is in [04-refute-recompute.ps1](/C:/Users/Dylan/projects/company-reports/FISV/FISV-20261113T000702Z-8199/workings/04-refute-recompute.ps1).

## Ledger

| ID | Type | Finding and evidence | Disposition | Applied | Signed per-share effect |
|---|---|---|---|---|---|
| R1 | Assumption | The model treated merchant and settlement advances as a perpetual percentage-of-total-revenue outflow. The filing instead identifies a $713 owner-funded revolving asset, down from $1,025 at year-end, with six-to-twelve-month or shorter collections and third-party sales. Replace the flow with changes in the asset at 6.978114% of Merchant revenue; retain Elevate costs separately. | Confirmed | Yes | Estimate: O1 **+$9.20**; O2 **+$6.06**; O3 **+$5.57**; O4 **+$2.24**; O5 $0.00; weighted **+$6.22**. |
| R2 | Assumption | The $45 excess asset included unavailable cash. The filing reports only $193 available, below the stated $500 operating minimum; corrected excess assets are zero and `L` becomes 55.61823770%. | Confirmed | Yes | Estimate: O1 **−$0.08**; O2 **−$0.08**; O3 **−$0.08**; O4 **−$0.08**; O5 $0.00 after floor; weighted **−$0.08**. |
| R3 | Assumption | After R1, O3’s 1.5% terminal growth implied an above-`r` return supported only by the time-boxed Clover moat. Cap `g` at 0.5365201613%, where flow and incremental returns are no greater than `r`. | Confirmed | Yes | Estimate: O3 **−$6.10**; O1/O2/O4/O5 $0.00; weighted **−$1.34**. |
| R4 | Calculation error | Independent reconstruction reproduced every original outcome, the $96.48 weighted value, `r`, discounting, terminal values and balance identities. No arithmetic or transcription error was reproduced. | Rejected | No | Exact: O1–O5 and weighted value **$0.00**. |
| R5 | Assumption | Correcting R1 exposes 59%/38% O1/O2 new-capital returns. Financial’s structural switching-cost moat exists, but Fiserv discloses no segment assets or invested capital, so the amount of consolidated return it can carry cannot be verified. Do not invent reinvestment or a growth reduction without segment evidence. | Unresolved | No | Cannot compute: requires segment invested capital, incremental capex, contract acquisition costs and NOPAT. |

## Workings

| Outcome | Modeled value | Recomputed and corrected value |
|---|---:|---:|
| O1 Converged renewal | $130.45 | **$139.57** |
| O2 Core-led recovery | $96.10 | **$102.07** |
| O3 Commerce-led recovery | $100.49 | **$99.88** |
| O4 Dual erosion | $40.27 | **$42.43** |
| O5 Balance-sheet break | $0.00 | **$0.00** |
| **Probability-weighted value** | **$96.48** | **$101.27** |

## Change log

Effects are shown sequentially so each finding’s effect remains separate.

| Finding | ID | Probability before → after | Value before → after |
|---|---|---|---|
| R1 | O1 | 38% → 38% | $130.45 → $139.65 |
| R1 | O2 | 17% → 17% | $96.10 → $102.16 |
| R1 | O3 | 22% → 22% | $100.49 → $106.06 |
| R1 | O4 | 21% → 21% | $40.27 → $42.51 |
| R1 | O5 | 2% → 2% | $0.00 → $0.00 |
| R2 | O1 | 38% → 38% | $139.65 → $139.57 |
| R2 | O2 | 17% → 17% | $102.16 → $102.07 |
| R2 | O3 | 22% → 22% | $106.06 → $105.98 |
| R2 | O4 | 21% → 21% | $42.51 → $42.43 |
| R2 | O5 | 2% → 2% | $0.00 → $0.00 |
| R3 | O3 | 22% → 22% | $105.98 → $99.88 |

## Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | Converged renewal | 38% | **$139.57** |
| O2 | Core-led recovery | 17% | **$102.07** |
| O3 | Commerce-led recovery | 22% | **$99.88** |
| O4 | Dual erosion | 21% | **$42.43** |
| O5 | Balance-sheet break | 2% | **$0.00** |
|  | **Probability-weighted scenario value** | **100%** | **$101.27** |