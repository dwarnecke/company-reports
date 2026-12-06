Constants — **r = 9.51% = 5.10%** nominal 10-year Treasury par yield ([U.S. Treasury, Daily Treasury Par Yield Curve Rates, November 12, 2026 row](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value=2026&type=daily_treasury_yield_curve)) **+ 4.41%** implied U.S. ERP, trailing 12 months with adjusted payout ([Damodaran, November 1, 2026](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm)); valuation date **November 12, 2026**; diluted shares **76.1 million**; excess assets **$86 million**; **L = 54.9404% = $2,352 million debt ÷ $4,281 million operating invested capital**; schedules are **USD millions except ratios and per-share values**.

# Adient plc — model stage

## Model result

The probability-weighted scenario value is **$22.22 per share**. This is not a statistical expectation or a market-price comparison.

| ID | Outcome | Probability | Per-share value | Value with net borrowing zero |
|---|---|---:|---:|---:|
| O1 | Localized renewal | 27% | **$46.09** | $41.39 |
| O2 | Managed stagnation | 48% | **$20.36** | $17.76 |
| O3 | Customer squeeze | 22% | **$0.00** | $0.00 |
| O4 | Refinancing failure | 3% | **$0.00** | $0.00 |
|  | **Probability-weighted** | **100%** | **$22.22** | **$19.70** |

The outcome definitions and probabilities are unchanged.

## Prominent model reconciliation

The explicit income statements expose a calculation problem in the weigh-stage steady-state owner-cash margins. Those top-down margins did not fully reconcile regional EBITDA with opening debt, interest, jurisdictional taxes, noncontrolling claims and reinvestment sufficient to support terminal growth.

- O1’s modeled terminal owner-cash margin is **1.76% including policy borrowing and 1.50% with borrowing zero**, versus the weigh-stage 2.0%.
- O2 is **0.81% including borrowing and 0.66% without**, versus 0.9%.
- O3 is **−1.25% including borrowing**, versus −0.3%. A 3.5%–4.5% EBITDA margin cannot support D&A, interest, jurisdictional taxes, NCI and recurring restructuring cash on the current capital structure.

These are reproduced model reconciliations, not valuation-driven assumption changes. The business mechanisms and unconditional probabilities remain intact.

All modeled amounts below are derived amounts from stated judgments unless marked S. The complete calculation is in [03-model-dcf.ps1](C:/Users/Dylan/projects/company-reports/ADNT/ADNT-20261113T000649Z-ed10/workings/03-model-dcf.ps1), SHA-256 `8376FA188267A69E4ED5E8F195BBB2B33B5992A07D7B22CE4685D21A99F770B6`.

## Rate, timing and opening balance sheet

### Common equity hurdle

The latest available observations on the valuation date were:

- Treasury nominal 10-year par yield: **5.10% = 0.0510**, November 12, 2026 (S).
- Damodaran implied U.S. ERP: **4.41% = 0.0441**, November 1, 2026, trailing 12 months with adjusted payout (S).
- `r = 0.0510 + 0.0441 = 0.0951`, or **9.51%** (D), with no intermediate rounding.

Every operating outcome uses 9.51% for explicit cash flows and terminal value. The only other hurdle rates are the required sensitivities at 8.51% and 10.51%.

### Period timing

Period 1 runs from November 13, 2026 through November 12, 2027:

- Remaining FY2027 after the valuation date: **322 days**.
- First FY2028 stub: **43 days**.
- Total: **365 days**.

Each period is therefore modeled from 322/365 of one fiscal year plus 43/365 of the next. Cash flows from October 1 through November 12, 2026 are excluded because they precede the valuation date.

The latest balance sheet is September 30, 2026. No filed post-balance-sheet transaction balances establish the intervening changes, so September balances are carried to November 12. This assumes no material net change in debt or excess cash during those 43 days; it is an unresolved timing limitation.

### Operating invested capital and financing share

From the furnished September 2026 balance sheet:

- Total assets: $8,818 million.
- Excess cash: $886 cash less $800 operating minimum = **$86 million**.
- Non-interest-bearing operating liabilities: $3,058 AP/accruals + $656 other current liabilities + $737 other noncurrent liabilities = **$4,451 million**.
- Operating invested capital: $8,818 − $86 − $4,451 = **$4,281 million**.
- `L = $2,352 debt / $4,281 invested capital = 54.9404344779%`.

Source: [Adient FY2026 results, Appendix pp. 2 and 12](https://www.sec.gov/Archives/edgar/data/1670541/000167054126000114/a11042026adientform8-kex991.htm).

The opening operating balance sheet is:

| Operating asset or financing line | Amount |
|---|---:|
| Operating cash | $800 |
| Net PP&E | $1,401 |
| Operating NWC: AR + inventory + other current assets − AP/accruals − other current liabilities | $(554) |
| Other net operating assets, including goodwill, intangibles, affiliates and other assets net of operating liabilities | $2,634 |
| **Operating invested capital** | **$4,281** |
| Debt | $2,352 |
| Non-debt/owner capital | $1,929 |

The $86 million excess cash is added once to equity value. Interest income is not forecast. The remaining $800 million cash stays inside operating invested capital.

For O1–O3, each period’s net borrowing is:

> `54.9404344779% × (capex − D&A + WC investment + other reinvestment)`.

The same share is used in the terminal year. The filings disclose facilities and conditions but do not support a different marginal funding share for any surviving outcome. Owners fund the remainder at `r`, with no change in share count.

## Period 1 comparisons

The latest Q4 annualized run rates are revenue $3,730 × 4 = **$14,920 million**; adjusted EBITDA margin $229 ÷ $3,730 = **6.14%**; capex $106 × 4 = **$424 million**; D&A ($75 + $12) × 4 = **$348 million**; and cash tax $23 × 4 = **$92 million**. [Adient FY2026 results, Appendix pp. 1, 3 and 11](https://www.sec.gov/Archives/edgar/data/1670541/000167054126000114/a11042026adientform8-kex991.htm)

FY2027 guidance is revenue $14.8–$15.0 billion, adjusted EBITDA $900–$925 million, capex $300–$325 million and cash taxes $105–$115 million. The derived guidance-midpoint margin is 6.12%. [Adient FY2026 Q4 presentation, pp. 15–17](https://investors.adient.com/~/media/Files/A/Adient-IR/reports-and-presentations/q4fy26-earnings-presentation.pdf)

### O1 period 1

| Metric | O1 outcome | FY2027 guidance | Q4 annualized run rate | Period-1 target or contract |
|---|---:|---:|---:|---|
| Revenue | $15,157 | $14,800–$15,000 | $14,920 | More than $400m Americas onshoring awards and roughly $1.1bn FY2025 China annual business wins; neither is enforceable volume |
| Adjusted EBITDA margin | 6.17% | 6.00%–6.25% | 6.14% | No signed margin target |
| Capex | $318 | $300–$325 | $424 | Customer launch plans; no signed total |
| D&A | $333 | Not given | $348 | None |
| Normalized tax/cash-tax proxy | $110 | $105–$115 | $92 | None |

### O2 period 1

| Metric | O2 outcome | FY2027 guidance | Q4 annualized run rate | Period-1 target or contract |
|---|---:|---:|---:|---|
| Revenue | $15,030 | $14,800–$15,000 | $14,920 | Same awards, offset by legacy roll-offs and timing |
| Adjusted EBITDA margin | 5.82% | 6.00%–6.25% | 6.14% | No signed margin target |
| Capex | $307 | $300–$325 | $424 | No signed total |
| D&A | $331 | Not given | $348 | None |
| Normalized tax/cash-tax proxy | $110 | $105–$115 | $92 | None |

### O3 period 1

| Metric | O3 outcome | FY2027 guidance | Q4 annualized run rate | Period-1 target or contract |
|---|---:|---:|---:|---|
| Revenue | $14,653 | $14,800–$15,000 | $14,920 | Awards are delayed or launch below expected volume |
| Adjusted EBITDA margin | 4.96% | 6.00%–6.25% | 6.14% | No signed margin target |
| Capex | $270 | $300–$325 | $424 | Launch spending is curtailed as demand weakens |
| D&A | $322 | Not given | $348 | None |
| Normalized tax/cash-tax proxy | $90 | $105–$115 | $92 | Profitable jurisdictions continue to generate tax |

### O4 period 1

| Metric | O4 outcome | FY2027 guidance | Q4 annualized run rate | Period-1 target or contract |
|---|---:|---:|---:|---|
| Revenue | $14,287 | $14,800–$15,000 | $14,920 | Program deterioration overrides the announced awards |
| Adjusted EBITDA margin | 4.01% | 6.00%–6.25% | 6.14% | No signed margin target |
| Capex | $254 | $300–$325 | $424 | Liquidity preservation curtails investment |
| D&A | $314 | Not given | $348 | None |
| Normalized tax/cash-tax proxy | $80 | $105–$115 | $92 | Tax persists in profitable legal entities |

No revenue forecast is more than 2% above guidance midpoint. The material deviations exceeding 10% are justified below.

# O1 — Localized renewal

## Drivers and value

China local-OEM/high-content awards and Americas onshoring launch successfully; EMEA capacity actions raise its margin without equivalent new restructuring leakage. Revenue reaches $17.0 billion around period 5 and $18.6 billion in period 10. Consolidated adjusted EBITDA margin peaks near 7.0% and fades to 6.75%.

**Value: $46.09 per share; $41.39 with net borrowing set to zero.**

### Income schedule

| P | End date | Americas | EMEA | Asia | Revenue | Adj. EBITDA | EBIT | Interest | Pretax | Tax | NCI | NI common |
|---:|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2027-11-12 | 7,335.88 | 4,644.42 | 3,269.18 | 15,157.47 | 935.38 | 568.93 | 182.28 | 386.65 | 110.00 | 84.59 | 192.06 |
| 2 | 2028-11-12 | 7,557.73 | 4,623.92 | 3,498.02 | 15,586.74 | 1,018.34 | 644.64 | 186.41 | 458.23 | 114.56 | 87.01 | 256.66 |
| 3 | 2029-11-12 | 7,797.75 | 4,626.65 | 3,738.51 | 16,069.04 | 1,083.78 | 701.72 | 190.13 | 511.59 | 127.90 | 89.26 | 294.43 |
| 4 | 2030-11-12 | 8,026.97 | 4,652.52 | 3,958.18 | 16,542.87 | 1,140.41 | 750.40 | 193.44 | 556.96 | 139.24 | 90.55 | 327.17 |
| 5 | 2031-11-12 | 8,222.81 | 4,699.04 | 4,151.23 | 16,977.33 | 1,179.70 | 782.84 | 190.18 | 592.67 | 148.17 | 90.82 | 353.68 |
| 6 | 2032-11-12 | 8,385.30 | 4,747.15 | 4,314.74 | 17,350.48 | 1,212.65 | 810.12 | 193.04 | 617.09 | 154.27 | 90.09 | 372.73 |
| 7 | 2033-11-12 | 8,534.22 | 4,804.12 | 4,463.14 | 17,703.80 | 1,224.32 | 813.59 | 195.91 | 617.68 | 154.42 | 89.26 | 374.00 |
| 8 | 2034-11-12 | 8,669.75 | 4,862.34 | 4,594.34 | 18,027.77 | 1,236.82 | 818.58 | 199.00 | 619.58 | 154.90 | 91.89 | 372.80 |
| 9 | 2035-11-12 | 8,798.76 | 4,925.55 | 4,707.54 | 18,332.20 | 1,249.50 | 824.19 | 202.28 | 621.91 | 155.48 | 94.15 | 372.28 |
| 10 | 2036-11-12 | 8,920.90 | 4,988.99 | 4,809.97 | 18,619.22 | 1,257.72 | 825.75 | 205.77 | 619.98 | 154.99 | 96.20 | 368.78 |

EBIT equals adjusted EBITDA less D&A and SBC. Restructuring excluded from adjusted EBITDA is captured as other reinvestment rather than being added back without a cash charge.

### Owner-cash and operating-balance-sheet schedule

| P | D&A | Capex | WC inv. | Other reinv. | Net borrowing | Owner cash | PV owner cash | Op. cash | Net PP&E | Op. NWC | Other NOA | Invested capital | Debt |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 333.10 | 318.31 | 15.16 | 96.69 | 53.33 | 148.33 | 135.45 | 800 | 1,386.21 | (538.84) | 2,730.69 | 4,378.06 | 2,405.33 |
| 2 | 339.41 | 327.32 | 15.59 | 83.84 | 47.98 | 217.30 | 181.20 | 800 | 1,374.12 | (523.26) | 2,814.53 | 4,465.40 | 2,453.31 |
| 3 | 346.70 | 337.45 | 16.07 | 70.95 | 42.73 | 259.39 | 197.51 | 800 | 1,364.86 | (507.19) | 2,885.49 | 4,543.16 | 2,496.03 |
| 4 | 353.62 | 347.40 | 16.54 | 61.87 | 39.66 | 294.64 | 204.87 | 800 | 1,358.65 | (490.64) | 2,947.35 | 4,615.35 | 2,535.69 |
| 5 | 359.51 | 356.52 | 16.98 | 55.41 | 38.13 | 322.41 | 204.71 | 800 | 1,355.66 | (473.67) | 3,002.76 | 4,684.76 | 2,573.82 |
| 6 | 364.36 | 364.78 | 17.35 | 52.05 | 38.36 | 341.27 | 197.87 | 800 | 1,356.07 | (456.32) | 3,054.82 | 4,754.57 | 2,612.18 |
| 7 | 371.78 | 375.74 | 17.70 | 53.11 | 41.08 | 340.30 | 180.17 | 800 | 1,360.04 | (438.61) | 3,107.93 | 4,829.35 | 2,653.27 |
| 8 | 378.58 | 386.23 | 18.03 | 54.08 | 43.82 | 336.86 | 162.86 | 800 | 1,367.68 | (420.58) | 3,162.01 | 4,909.11 | 2,697.08 |
| 9 | 384.98 | 396.41 | 18.33 | 55.00 | 46.57 | 334.08 | 147.49 | 800 | 1,379.12 | (402.25) | 3,217.01 | 4,993.87 | 2,743.66 |
| 10 | 391.00 | 406.34 | 18.62 | 55.86 | 49.35 | 328.31 | 132.36 | 800 | 1,394.46 | (383.63) | 3,272.86 | 5,083.69 | 2,793.00 |

Owner cash bridge, period 1:

> $192.06 NI common + $333.10 D&A − $318.31 capex − $15.16 WC investment − $96.69 other reinvestment + $53.33 net borrowing = **$148.33**.

### Terminal and valuation

| Terminal item | O1 |
|---|---:|
| Growth | 1.50% |
| Revenue | $18,898.51 |
| Adjusted EBITDA margin | 6.75% |
| NI common | $374.31 |
| D&A | $396.87 |
| Capex | $412.44 |
| WC investment | $18.90 |
| Other reinvestment | $56.70 |
| Net investment | $91.16 |
| Net borrowing | $50.09 |
| Owner cash | $333.24 |
| Invested capital | $5,174.85 |
| Reinvestment rate, net investment/NI | 24.35% |
| `g / reinvestment rate` | 6.16% |
| Incremental return from balance-sheet change | 6.07% |

Both terminal return measures are below `r = 9.51%` and below research’s rough historical 15.85% adjusted pre-tax return. No moat is required to support excess returns after period 10. Awarded-program switching costs end when programs roll off; the structural installed-footprint moat is treated as preserving eligibility, not pricing power.

| Valuation component | O1 |
|---|---:|
| PV periods 1–10 | $1,744.49 |
| Terminal value at period 10 | $4,160.24 |
| PV terminal value | $1,677.19 |
| Excess cash | $86.00 |
| Equity value | $3,507.67 |
| **Per share** | **$46.09** |
| Net borrowing zero | $41.39 |
| `r − 100 bp` | $52.82 |
| `r + 100 bp` | $40.86 |
| Hold FY2032 pre-fade ratios through period 10 | $51.55 |

# O2 — Managed stagnation

## Drivers and value

Asia growth and periodic recoveries offset flat Americas production, weak EMEA and continued price-downs. Revenue reaches $16.3 billion in period 10, but adjusted EBITDA margin fades from about 6.1% to 5.88%.

**Value: $20.36 per share; $17.76 with net borrowing set to zero.**

### Income schedule

| P | End date | Americas | EMEA | Asia | Revenue | Adj. EBITDA | EBIT | Interest | Pretax | Tax | NCI | NI common |
|---:|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2027-11-12 | 7,258.47 | 4,641.69 | 3,222.31 | 15,030.44 | 874.38 | 510.64 | 182.28 | 328.36 | 110.00 | 83.78 | 134.58 |
| 2 | 2028-11-12 | 7,262.74 | 4,597.98 | 3,317.03 | 15,084.81 | 889.62 | 524.57 | 186.36 | 338.20 | 105.00 | 86.24 | 146.96 |
| 3 | 2029-11-12 | 7,299.05 | 4,577.68 | 3,399.96 | 15,182.83 | 905.75 | 538.33 | 189.82 | 348.51 | 100.00 | 88.40 | 160.11 |
| 4 | 2030-11-12 | 7,337.28 | 4,579.30 | 3,484.14 | 15,305.91 | 925.60 | 555.20 | 192.67 | 362.53 | 101.51 | 90.59 | 170.44 |
| 5 | 2031-11-12 | 7,389.51 | 4,594.12 | 3,563.01 | 15,450.89 | 944.49 | 570.58 | 201.32 | 369.26 | 103.39 | 92.64 | 173.23 |
| 6 | 2032-11-12 | 7,448.62 | 4,618.18 | 3,634.27 | 15,604.37 | 951.87 | 574.24 | 203.31 | 370.93 | 103.86 | 94.49 | 172.58 |
| 7 | 2033-11-12 | 7,509.10 | 4,651.06 | 3,706.09 | 15,768.56 | 955.08 | 573.48 | 205.03 | 368.46 | 103.17 | 96.36 | 168.93 |
| 8 | 2034-11-12 | 7,577.57 | 4,688.82 | 3,772.35 | 15,940.08 | 955.78 | 570.03 | 206.77 | 363.26 | 101.71 | 98.08 | 163.47 |
| 9 | 2035-11-12 | 7,654.25 | 4,731.57 | 3,836.03 | 16,122.21 | 958.73 | 568.58 | 208.60 | 359.98 | 100.79 | 99.74 | 159.45 |
| 10 | 2036-11-12 | 7,738.44 | 4,778.89 | 3,896.95 | 16,313.64 | 959.43 | 564.64 | 210.52 | 354.12 | 99.15 | 101.32 | 153.64 |

### Owner-cash and operating-balance-sheet schedule

| P | D&A | Capex | WC inv. | Other reinv. | Net borrowing | Owner cash | PV owner cash | Op. cash | Net PP&E | Op. NWC | Other NOA | Invested capital | Debt |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 330.67 | 307.24 | 15.03 | 104.33 | 52.70 | 91.36 | 83.43 | 800 | 1,377.57 | (538.97) | 2,738.33 | 4,376.92 | 2,404.70 |
| 2 | 331.87 | 300.80 | 15.08 | 97.16 | 44.60 | 110.38 | 92.04 | 800 | 1,346.50 | (523.88) | 2,835.48 | 4,458.10 | 2,449.30 |
| 3 | 334.02 | 295.52 | 15.18 | 90.20 | 36.75 | 129.97 | 98.97 | 800 | 1,308.01 | (508.70) | 2,925.68 | 4,524.98 | 2,486.05 |
| 4 | 336.73 | 293.51 | 15.31 | 83.27 | 30.41 | 145.49 | 101.16 | 800 | 1,264.79 | (493.40) | 3,008.95 | 4,580.34 | 2,516.46 |
| 5 | 339.92 | 293.57 | 15.45 | 76.34 | 24.96 | 152.76 | 96.99 | 800 | 1,218.43 | (477.95) | 3,085.29 | 4,625.78 | 2,541.42 |
| 6 | 343.30 | 296.85 | 15.60 | 69.85 | 21.43 | 155.00 | 89.87 | 800 | 1,171.99 | (462.34) | 3,155.14 | 4,664.79 | 2,562.85 |
| 7 | 346.91 | 303.13 | 15.77 | 67.62 | 21.76 | 151.08 | 79.99 | 800 | 1,128.21 | (446.57) | 3,222.76 | 4,704.40 | 2,584.62 |
| 8 | 350.68 | 309.62 | 15.94 | 66.76 | 22.87 | 144.71 | 69.96 | 800 | 1,087.15 | (430.63) | 3,289.51 | 4,746.03 | 2,607.49 |
| 9 | 354.69 | 316.38 | 16.12 | 65.91 | 24.02 | 139.75 | 61.70 | 800 | 1,048.84 | (414.51) | 3,355.42 | 4,789.75 | 2,631.51 |
| 10 | 358.90 | 323.40 | 16.31 | 65.25 | 25.31 | 132.88 | 53.57 | 800 | 1,013.34 | (398.20) | 3,420.68 | 4,835.82 | 2,656.82 |

Period-1 bridge:

> $134.58 + $330.67 − $307.24 − $15.03 − $104.33 + $52.70 = **$91.36**.

### Terminal and valuation

| Terminal item | O2 |
|---|---:|
| Growth | 1.00% |
| Revenue | $16,476.78 |
| Adjusted EBITDA margin | 5.88% |
| NI common | $155.18 |
| D&A | $362.49 |
| Capex | $326.63 |
| WC investment | $16.48 |
| Other reinvestment | $65.91 |
| Net investment | $46.53 |
| Net borrowing | $25.56 |
| Owner cash | $134.21 |
| Invested capital | $4,882.35 |
| Reinvestment rate | 29.98% |
| `g / reinvestment rate` | 3.34% |
| Balance-sheet incremental return | 3.30% |

Terminal returns are below both `r` and historical returns; no continuing excess return is assigned.

| Valuation component | O2 |
|---|---:|
| PV periods 1–10 | $827.68 |
| Terminal value | $1,577.13 |
| PV terminal value | $635.81 |
| Excess cash | $86.00 |
| Equity value | $1,549.49 |
| **Per share** | **$20.36** |
| Net borrowing zero | $17.76 |
| `r − 100 bp` | $22.91 |
| `r + 100 bp` | $18.35 |
| Hold FY2032 pre-fade ratios | $23.36 |

# O3 — Customer squeeze

## Drivers and value

Customer price-downs, program delays and EMEA underutilization reduce sales to about $12.4 billion before stabilization. Adjusted EBITDA margin falls to 3.7% and recovers only to 4.2%. Although EBITDA remains positive, interest, taxes in profitable jurisdictions and NCI leave common owners with continuing losses and funding requirements.

**Unfloored equity value: −$1,477.74 million. Reported value after the common-equity floor: $0.00 per share. Net borrowing zero also produces $0.00.**

### Income schedule

| P | End date | Americas | EMEA | Asia | Revenue | Adj. EBITDA | EBIT | Interest | Pretax | Tax | NCI | NI common |
|---:|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2027-11-12 | 7,097.40 | 4,514.78 | 3,133.17 | 14,653.33 | 726.93 | 372.32 | 188.16 | 184.16 | 90.00 | 78.33 | 15.83 |
| 2 | 2028-11-12 | 6,679.48 | 4,203.73 | 3,007.84 | 13,798.11 | 613.00 | 279.09 | 196.40 | 82.69 | 75.00 | 75.20 | (67.51) |
| 3 | 2029-11-12 | 6,353.02 | 3,956.20 | 2,894.36 | 13,109.71 | 532.76 | 215.50 | 204.93 | 10.57 | 60.00 | 72.36 | (121.79) |
| 4 | 2030-11-12 | 6,113.34 | 3,767.29 | 2,843.17 | 12,629.00 | 478.62 | 173.00 | 213.41 | (40.41) | 50.00 | 71.08 | (161.49) |
| 5 | 2031-11-12 | 5,998.15 | 3,658.60 | 2,846.52 | 12,407.51 | 455.86 | 155.60 | 233.64 | (78.04) | 50.00 | 71.16 | (199.21) |
| 6 | 2032-11-12 | 5,945.17 | 3,589.66 | 2,876.68 | 12,314.79 | 464.07 | 166.05 | 235.23 | (69.18) | 50.00 | 71.92 | (191.10) |
| 7 | 2033-11-12 | 5,948.67 | 3,557.95 | 2,919.83 | 12,328.77 | 483.64 | 185.29 | 236.66 | (51.38) | 50.00 | 73.00 | (174.37) |
| 8 | 2034-11-12 | 5,979.82 | 3,560.05 | 2,963.63 | 12,404.84 | 501.21 | 201.01 | 238.22 | (37.21) | 50.00 | 74.09 | (161.31) |
| 9 | 2035-11-12 | 6,022.39 | 3,579.11 | 3,008.08 | 12,509.94 | 516.92 | 214.18 | 239.92 | (25.75) | 50.00 | 75.20 | (150.95) |
| 10 | 2036-11-12 | 6,071.28 | 3,608.59 | 3,053.20 | 12,632.44 | 532.72 | 227.02 | 241.77 | (14.75) | 50.00 | 76.33 | (141.08) |

### Owner-cash and operating-balance-sheet schedule

| P | D&A | Capex | WC inv. | Other reinv. | Net borrowing | Owner cash | PV owner cash | Op. cash | Net PP&E | Op. NWC | Other NOA | Invested capital | Debt |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 322.37 | 270.27 | (27.67) | 131.88 | 28.63 | (7.64) | (6.98) | 800 | 1,348.90 | (581.67) | 2,765.88 | 4,333.10 | 2,380.63 |
| 2 | 303.56 | 247.59 | (12.25) | 123.41 | 30.32 | (92.38) | (77.03) | 800 | 1,292.93 | (593.92) | 2,889.29 | 4,388.30 | 2,410.95 |
| 3 | 288.41 | 228.67 | — | 110.69 | 27.99 | (144.75) | (110.22) | 800 | 1,233.19 | (593.92) | 2,999.97 | 4,439.24 | 2,438.94 |
| 4 | 277.84 | 214.69 | — | 100.30 | 20.41 | (178.23) | (123.93) | 800 | 1,170.04 | (593.92) | 3,100.27 | 4,476.40 | 2,459.35 |
| 5 | 272.97 | 211.22 | — | 92.33 | 16.80 | (212.99) | (135.23) | 800 | 1,108.30 | (593.92) | 3,192.61 | 4,506.98 | 2,476.16 |
| 6 | 270.93 | 212.10 | — | 86.20 | 15.04 | (203.44) | (117.95) | 800 | 1,049.48 | (593.92) | 3,278.81 | 4,534.37 | 2,491.20 |
| 7 | 271.23 | 214.81 | — | 86.30 | 16.42 | (187.84) | (99.45) | 800 | 993.05 | (593.92) | 3,365.11 | 4,564.25 | 2,507.62 |
| 8 | 272.91 | 218.62 | — | 86.83 | 17.88 | (175.97) | (85.08) | 800 | 938.77 | (593.92) | 3,451.94 | 4,596.79 | 2,525.50 |
| 9 | 275.22 | 222.97 | — | 87.57 | 19.41 | (166.87) | (73.67) | 800 | 886.52 | (593.92) | 3,539.51 | 4,632.12 | 2,544.91 |
| 10 | 277.91 | 227.38 | — | 88.43 | 20.82 | (158.15) | (63.76) | 800 | 835.99 | (593.92) | 3,627.94 | 4,670.02 | 2,565.73 |

Period-1 bridge:

> $15.83 + $322.37 − $270.27 − (−$27.67) − $131.88 + $28.63 = **−$7.64**.

### Terminal and valuation

| Terminal item | O3 |
|---|---:|
| Growth | 0.00% |
| Revenue | $12,632.44 |
| Adjusted EBITDA margin | 4.22% |
| NI common | $(141.08) |
| D&A | $277.91 |
| Capex | $227.38 |
| WC investment | $0 |
| Other reinvestment | $88.43 |
| Net investment | $37.90 |
| Net borrowing | $20.82 |
| Owner cash | $(158.15) |
| Invested capital | $4,707.91 |

A conventional return-on-new-capital calculation is not meaningful because terminal NI is negative. Zero terminal growth does not eliminate required restructuring and program spending.

| Valuation component | O3 |
|---|---:|
| PV periods 1–10 | $(893.29) |
| Terminal value | $(1,663.02) |
| PV terminal value | $(670.44) |
| Excess cash | $86.00 |
| **Unfloored equity** | **$(1,477.74)** |
| Equity after floor | $0 |
| **Per share** | **$0.00** |
| Net borrowing zero | $0.00 |
| `r − 100 bp` / `r + 100 bp` | $0.00 / $0.00 |
| Hold pre-fade ratios | $0.00 |

# O4 — Refinancing failure

## Drivers and value

Program losses cause revenue and EBITDA to contract sharply. EBITDA is below $400 million in period 2 and negative by period 4. The ABL maturity and 2031 debt wall cannot be refinanced sustainably; restructuring occurs during period 5. Pre-event common cash flows are negative, and common recovery is assumed to be zero.

**Unfloored equity value: −$1,308.10 million. Reported value: $0.00 per share, also $0.00 with net borrowing set to zero.**

### Pre-event income and receipts

| P | End date | Americas | EMEA | Asia | Revenue | Adj. EBITDA | EBIT | Interest | Pretax | Tax | NCI | NI common |
|---:|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2027-11-12 | 6,918.08 | 4,404.97 | 3,055.96 | 14,286.99 | 573.51 | 227.77 | 194.04 | 33.73 | 80.00 | 76.40 | (122.67) |
| 2 | 2028-11-12 | 6,226.27 | 3,964.47 | 2,811.49 | 12,909.29 | 295.09 | (17.32) | 213.72 | (231.04) | 60.00 | 70.29 | (361.33) |
| 3 | 2029-11-12 | 5,617.00 | 3,576.53 | 2,592.72 | 11,692.39 | 65.09 | (217.86) | 238.89 | (456.75) | 40.00 | 64.82 | (561.57) |
| 4 | 2030-11-12 | 5,186.08 | 3,302.15 | 2,442.94 | 10,836.36 | (100.20) | (362.44) | 276.28 | (638.73) | 30.00 | 61.07 | (729.80) |
| 5 | 2031-11-12 | — | — | — | — | — | — | — | — | — | — | — |
| 6 | 2032-11-12 | — | — | — | — | — | — | — | — | — | — | — |
| 7 | 2033-11-12 | — | — | — | — | — | — | — | — | — | — | — |
| 8 | 2034-11-12 | — | — | — | — | — | — | — | — | — | — | — |
| 9 | 2035-11-12 | — | — | — | — | — | — | — | — | — | — | — |
| 10 | 2036-11-12 | — | — | — | — | — | — | — | — | — | — | — |

Periods 5–10 are post-event rather than operating forecasts.

| P | D&A | Capex | WC inv. | Other reinv. | Net borrowing | Owner cash | PV owner cash | Invested capital | Debt | Event |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---|
| 1 | 314.31 | 254.09 | (44.40) | 145.95 | 22.70 | (141.29) | (129.02) | 4,322.32 | 2,374.70 | Operating |
| 2 | 284.00 | 203.77 | (51.64) | 157.69 | 14.18 | (372.96) | (311.00) | 4,348.14 | 2,388.89 | Operating |
| 3 | 257.23 | 161.13 | (45.49) | 166.26 | 13.55 | (572.69) | (436.07) | 4,372.81 | 2,402.44 | Operating |
| 4 | 238.40 | 127.59 | (31.29) | 175.83 | 18.53 | (745.00) | (518.01) | 4,406.54 | 2,420.97 | Operating |
| 5 | — | — | — | — | — | — | — | — | — | Default/restructuring; common recovery $0 |
| 6 | — | — | — | — | — | — | — | — | — | Post-event |
| 7 | — | — | — | — | — | — | — | — | — | Post-event |
| 8 | — | — | — | — | — | — | — | — | — | Post-event |
| 9 | — | — | — | — | — | — | — | — | — | Post-event |
| 10 | — | — | — | — | — | — | — | — | — | Post-event |

The zero common recovery is a judgment. The ABL holds first-priority liens over receivables, inventory and bank accounts and second-priority liens over other assets; the Term Loan B is also secured, while the modeled operating losses consume the remaining book equity before the maturity wall. [Adient June 2026 10-Q, Note 8, pp. 12–14](https://www.sec.gov/Archives/edgar/data/1670541/000167054126000093/adnt-20260630.htm)

| Valuation component | O4 |
|---|---:|
| PV pre-event owner cash | $(1,394.10) |
| Common recovery | $0 |
| Excess cash | $86.00 |
| **Unfloored equity** | **$(1,308.10)** |
| Equity after floor | $0 |
| **Per share** | **$0.00** |
| Net borrowing zero | $0.00 |
| Rate sensitivities | $0.00 |

# Assumption register and justifications

| Assumption | Definition, period and value | Outcomes | Evidence | Uncertainty |
|---|---|---|---|---|
| Equity hurdle | Treasury 5.10% + ERP 4.41% = **9.51%** | All | Treasury 11/12/26; Damodaran 11/1/26 | Spot rate and ERP will change, but policy fixes them at the valuation date |
| Shares | **76.1m**, held constant | All | 74.8m period-end shares plus estimated dilution from current awards; FY2026 release pp. 1 and 10 | Different measurement dates and award performance |
| Excess assets | **$86m**, $886 cash less $800 operating requirement | All | FY2026 cash; company’s approximately $800m day-to-day requirement | Legal-entity mobility remains undisclosed |
| Financing share | **L = 54.9404%** of net investment | O1–O3; pre-event O4 | Debt and operating invested capital calculation above | Future lenders could impose lower leverage; no outcome-specific share is evidenced |
| Segment revenue | Annual segment paths shown in schedules | All | FY2026 segment revenue; China wins; Americas onshoring; EMEA/customer risks | Awards lack enforceable quantities |
| EBITDA margins | O1 6.17%→6.75%; O2 5.82%→5.88%; O3 4.96%→4.22%; O4 4.01%→negative | Respective outcome | FY2021–FY2026 consolidated range 4.78%–6.70%; FY2026 regional results; restructuring bridges | Program mix and recoveries are not disclosed by customer |
| D&A | Approximately **2.1%–2.2% of revenue** | O1–O3 | Five-year D&A/revenue history approximately 2.2%–2.5%; FY2026 2.20% | Asset closures and impairments can change the base |
| Capex | O1 roughly 2.1% rising to 2.2%; O2 2.05% falling then returning to 2.0%; O3 1.85%→1.8%; O4 curtailed | All | Five-year history 1.61%–2.05%; FY2027 guide $300–$325m | Customer launch schedules can move spending between periods |
| Working capital | O1/O2 0.1% of revenue investment; O3/O4 early releases during contraction | All | Historical broad ratio −1.16% to +0.67%; FY2026 non-GAAP release is not repeatable | Company bridge does not reconcile fully to GAAP lines |
| Other reinvestment | Cash restructuring and program/tooling investment excluded from normalized NI: O1 0.65%→0.30%; O2 0.70%→0.40%; O3 0.90%→0.70% | O1–O3 | FY2026 cash restructuring $105m, or 0.69% of revenue; seven consecutive years of actions | Classification between P&L, capex, WC and long-term assets |
| SBC | **0.22% of revenue**, remains an expense | O1–O3 | Five-year history about 0.21%–0.26%; FY2026 $34m | Award mix |
| NCI | Approximately **2.0%–2.6% of Asia revenue** | O1–O4 | FY2026 $82m NCI versus $3,148m Asia revenue | JV profitability and ownership mix |
| Tax | Higher of 25%–28% of positive pretax income and a declining jurisdictional floor; O3/O4 retain tax despite consolidated losses | All | FY2026 cash tax $127m; FY2027 guide $105–$115m; taxes arise by jurisdiction | NOL utilization and jurisdictional income are not disclosed |
| Interest | O1/O2 7.75% before refinancing, then 7.5%/8.0%; O3 rises to 9.5%; O4 reaches 11.5% before default | All | Existing 7.5% and 8.25% notes; TLB at SOFR + 2%; $182.5m FY2027 guide midpoint | Future Treasury rates and spreads |
| Terminal growth | O1 **1.5%**, O2 **1.0%**, O3 **0%** | O1–O3 | Mature, cyclical industry and no demonstrated broad pricing moat | Long-term inflation and geographic mix |
| O4 recovery | **Zero common recovery** | O4 | Secured priority, modeled losses and maturity failure | No contemporaneous restructuring valuation exists |
| Acquisitions/dividends | None modeled | All | Not required by any announced binding plan | A future EMEA consolidation could change the path |
| Buybacks | None; shares remain 76.1m | All | Policy requirement; authorization is discretionary | Actual repurchases could change per-share ownership |

## Period-1 deviation justifications

- Q4 capex annualizes to $424 million, more than 10% above every period-1 outcome. Q4 was launch-heavy and seasonally concentrated; the $300–$325 million FY2027 company guide and FY2026’s $311 million full-year capex are better annual anchors.
- O1 and O2 tax of $110 million is 19.6% above the Q4 annualized $92 million but equals FY2027 guidance midpoint.
- O3’s 4.96% EBITDA margin is approximately 19% below the Q4 run rate and its $270 million capex is 13.5% below guidance midpoint. This outcome explicitly assumes delayed/cancelled programs, price concessions and liquidity preservation.
- O4’s 4.01% margin is approximately 35% below the run rate; capex is approximately 19% below guidance midpoint and tax 27% below guidance. This is the distinct path in which program losses begin the multi-year deterioration that causes refinancing failure.
- O3 and O4 retain tax during consolidated losses because Adient operates through numerous taxable jurisdictions and JVs; consolidated losses do not establish that every legal entity has usable NOLs.

## Financing and refinancing

The existing Term Loan B carries SOFR plus 2%, and Adient’s notes carry 7.5% and 8.25% coupons. The ABL has $834 million of disclosed availability but is borrowing-base and covenant dependent; the TLB’s incremental facility is conditioned partly on first-lien net leverage. [Adient June 2026 10-Q, Note 8](https://www.sec.gov/Archives/edgar/data/1670541/000167054126000093/adnt-20260630.htm)

O1 refinances at 7.5%; O2 at 8.0%; O3 at 9.5%. These are judgments tied to each operating mechanism, not alternate discount rates. In all cases interest is charged on opening debt. O1–O3 remain below the currently disclosed $834 million ABL availability in cumulative modeled incremental debt, but that does not establish permanent lender commitment.

The no-net-borrowing sensitivity holds opening debt constant, removes each period’s borrowing flow and recalculates interest and owner cash. It does not assume debt repayment funded from unmodeled cash.

## Terminal fade

Fade begins after FY2032:

- O1 China growth and regional margins decline as awarded programs age, switching costs end and rivals imitate product content.
- O2 Asia growth and consolidated margin fade toward mature-industry economics.
- O3 reaches zero terminal growth and retains restructuring leakage.

The “hold pre-fade” sensitivity keeps FY2032 growth, segment margins, capex, D&A, working capital and other reinvestment ratios through period 10:

| Outcome | Modeled fade value | Hold pre-fade value |
|---|---:|---:|
| O1 | $46.09 | $51.55 |
| O2 | $20.36 | $23.36 |
| O3 | $0.00 | $0.00 |
| Probability-weighted | **$22.22** | **$25.13** |

## Rate sensitivity

| Outcome | 8.51% | 9.51% | 10.51% |
|---|---:|---:|---:|
| O1 | $52.82 | $46.09 | $40.86 |
| O2 | $22.91 | $20.36 | $18.35 |
| O3 | $0.00 | $0.00 | $0.00 |
| O4 | $0.00 | $0.00 | $0.00 |
| **Probability-weighted** | **$25.26** | **$22.22** | **$19.84** |

## Limitations

- FY2026 results are furnished and unaudited; the FY2026 10-K was not filed by the valuation date.
- Program-level prices, units, contribution margins, launch capital and customer profitability are not disclosed.
- Tax expense is modeled using cash-tax guidance and jurisdictional floors because a ten-year jurisdictional taxable-income schedule is unavailable.
- NCI is tied to Asia revenue as the best reproducible proxy; unconsolidated affiliate income and distributions may diverge.
- The operating-balance-sheet “other NOA” line is necessarily aggregated because customer tooling, deferred taxes, goodwill, pensions, affiliates and other long-term balances cannot be forecast individually from company guidance.
- Excess cash remains subject to legal-entity and repatriation constraints.
- O3’s zero value does not mean immediate insolvency. It means the representative surviving path requires continuing owner funding whose discounted burden exceeds the positive assets and receipts.
- O4’s exact event date and restructuring forum are judgments; the model locates the common wipeout in period 5 around the 2030–2031 refinancing wall.

## Change log

| Finding | ID | Probability before → after | Value before → after |
|---|---|---|---|
| M1 — Sustainable terminal reinvestment and the full interest/tax/NCI bridge reduce O1 owner-cash conversion from the weigh-stage top-down indication | O1 | 27% → 27% | Not modeled → **$46.09/share** |
| M2 — Recurring restructuring and financing costs reconcile O2 to a 0.66% zero-borrow terminal owner-cash margin | O2 | 48% → 48% | Not modeled → **$20.36/share** |
| M3 — The stated O3 EBITDA range does not cover interest, tax, NCI and reinvestment; the equity floor binds | O3 | 22% → 22% | Not modeled → **$0.00/share** |
| M4 — Pre-event funding needs and zero common recovery cause the equity floor to bind | O4 | 3% → 3% | Not modeled → **$0.00/share** |

## Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | Localized renewal | 27% | **$46.09** |
| O2 | Managed stagnation | 48% | **$20.36** |
| O3 | Customer squeeze | 22% | **$0.00** |
| O4 | Refinancing failure | 3% | **$0.00** |
|  | **Probability-weighted scenario value** | **100%** | **$22.22** |