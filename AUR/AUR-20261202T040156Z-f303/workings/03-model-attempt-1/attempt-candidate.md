**AUR constants — `r = 0.0506 + 0.0462 = 0.0968` (9.68%)**, using Treasury’s December 1, 2026 nominal 10-year par yield and Damodaran’s December 1, 2026 trailing-12-month implied U.S. ERP with adjusted payout. Valuation date **December 1, 2026**. Diluted Class A-equivalent shares **2,206.447857 million**. Estimated excess assets **$750.021739 million** for the going concerns. `L = $0m / $868m = 0`. Perpetual nominal growth `g = 3.00%`. Units are USD millions except per-share values, per-mile rates, vehicle counts and percentages. [U.S. Treasury, Daily Treasury Par Yield Curve CMT Rates, December 1 snapshot, 10-year column](https://home.treasury.gov/?trk=article-ssr-frontend-pulse_little-text-block) · [Aswath Damodaran, Equity Risk Premiums, December 1 update](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm) · [Stage 01 Research](C:/Users/Dylan/projects/company-reports/AUR/AUR-20261202T040156Z-f303/01-research.md)

## Outcome schedules

Period 1 ends December 1, 2027, and period 10 ends December 1, 2036. Aurora reports one segment. The revenue schedules show its two freight offerings separately, with **TaaS** for Aurora-provided transport and **DaaS** for licensing the driver to a fleet. SBC is included in expenses. Net income to common uses the modeled cash-tax provision. Interest, preferred claims and net borrowing are zero throughout. Owner cash flow is net income plus D&A less physical capex, the increase in operating working capital and other operating investment. Cash flows occur at period end.

The operating balance sheets each carry $100 million of operating cash, $81 million of operating lease assets and $88 million of fixed operating liabilities, including $80 million of lease liabilities. The December 1 opening balances are $223.37 million of net plant, $617 million of acquired technology, $27 million and $100 million of current operating assets and liabilities, and $42 million of other operating assets. Opening operating assets are $1,090.37 million, funded by $188 million of operating liabilities and $902.37 million of operating equity. Equity rolls forward with net income, impairment where applicable, and owner contributions or distributions equal to the negative of owner cash flow. The balance sheets and terminal investment ratios reconcile before rounding. [Aurora, Q3 2026 Form 10-Q, balance sheet and Notes 4 and 8](https://www.sec.gov/Archives/edgar/data/1828108/000182810826000094/aur-20260930.htm) · [Reproducible PowerShell model](C:/Users/Dylan/projects/company-reports/AUR/AUR-20261202T040156Z-f303/workings/03-model-owner-dcf.ps1)

### A — Factory Standard

**$8.81 per share**, equal to the unfloored result. Owner cash flow turns positive in P5. Revenue grows fastest in P2–P4 as factory supply and binding carrier orders take over from early upfitting. In P5–P8 more paid miles and lower unit costs absorb the development base. In P9–P10 freight coverage expands more slowly, while service and engineering costs take back some margin. The $0.85 DaaS fee persists in this outcome. P5 and P10 revenue are $4.72 billion and $14.53 billion, versus Weigh’s roughly $4.5 billion and $14 billion. The difference is principally the retained TaaS fleet. [Stage 02 Weigh, A assumptions and size](C:/Users/Dylan/projects/company-reports/AUR/AUR-20261202T040156Z-f303/02-weigh.md)

| P | TaaS | DaaS | Revenue | Growth | Cost of revenue | Gross profit | R&D | SG&A | SBC included | EBIT | EBIT margin | Cash tax | Net income |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 122.82 | 30.72 | 153.54 | — | 199.34 | -45.81 | 858.45 | 194.62 | 219.85 | -1,098.88 | -715.72% | 0 | -1,098.88 |
| 2 | 191.90 | 339.15 | 531.05 | 245.88% | 437.86 | 93.19 | 898.80 | 215 | 230 | -1,020.61 | -192.19% | 0 | -1,020.61 |
| 3 | 206.00 | 1,062.93 | 1,268.93 | 138.95% | 794.22 | 474.71 | 965 | 250 | 255 | -740.30 | -58.34% | 0 | -740.30 |
| 4 | 220.50 | 2,558.50 | 2,779.00 | 119.00% | 1,424.15 | 1,354.85 | 1,018 | 300 | 280 | 36.85 | 1.33% | 3.44 | 33.41 |
| 5 | 228.98 | 4,488.00 | 4,716.98 | 69.74% | 2,180.45 | 2,536.53 | 1,106 | 360 | 330 | 1,070.53 | 22.70% | 46.80 | 1,023.73 |
| 6 | 211.90 | 7,458.75 | 7,670.65 | 62.62% | 3,334.31 | 4,336.34 | 1,474 | 550 | 420 | 2,312.34 | 30.15% | 97.90 | 2,214.44 |
| 7 | 192.72 | 10,752.50 | 10,945.22 | 42.69% | 4,619.53 | 6,325.69 | 1,860 | 760 | 520 | 3,705.69 | 33.86% | 440.30 | 3,265.39 |
| 8 | 170.94 | 12,675.20 | 12,846.14 | 17.37% | 5,374.32 | 7,471.82 | 2,126 | 930 | 620 | 4,415.82 | 34.37% | 1,087.64 | 3,328.18 |
| 9 | 148.50 | 13,724.10 | 13,872.60 | 7.99% | 6,035.70 | 7,836.90 | 2,410 | 1,130 | 700 | 4,296.90 | 30.97% | 1,058.86 | 3,238.05 |
| 10 | 150.48 | 14,382.00 | 14,532.48 | 4.76% | 6,320.34 | 8,212.14 | 2,674 | 1,350 | 775 | 4,188.14 | 28.82% | 1,005.15 | 3,182.99 |

| P | D&A | Physical capex | Δ working capital | Other investment | Net investment | Owner cash flow | PV |
|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 27.23 | 211.65 | 8.35 | 0 | 192.78 | -1,291.66 | -1,177.66 |
| 2 | 55 | 224 | 42.13 | 0 | 211.13 | -1,231.74 | -1,023.92 |
| 3 | 97 | 255 | 61.34 | 0 | 219.34 | -959.64 | -727.32 |
| 4 | 143 | 260 | 87.92 | 0 | 204.92 | -171.50 | -118.51 |
| 5 | 200 | 240 | 107.69 | 0 | 147.69 | 876.03 | 551.93 |
| 6 | 240 | 235 | 137.10 | 0 | 132.10 | 2,082.34 | 1,196.15 |
| 7 | 266 | 238 | 175.73 | 0 | 147.73 | 3,117.66 | 1,632.81 |
| 8 | 281 | 240 | 95.05 | 0 | 54.05 | 3,274.13 | 1,563.42 |
| 9 | 290 | 240 | 51.32 | 376.53 | 377.85 | 2,860.19 | 1,245.23 |
| 10 | 185 | 240 | 32.99 | 719.58 | 807.58 | 2,375.41 | 942.90 |

| P | Net plant | Acquired tech | Current op. assets | Other op. assets | Current op. liabilities | Total assets | Total liabilities | Operating equity |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 409.79 | 615 | 33.42 | 42 | 98.07 | 1,281.22 | 186.07 | 1,095.15 |
| 2 | 586.79 | 607 | 78.73 | 42 | 101.24 | 1,495.52 | 189.24 | 1,306.28 |
| 3 | 766.79 | 585 | 167.27 | 42 | 128.45 | 1,742.07 | 216.45 | 1,525.62 |
| 4 | 931.79 | 537 | 348.48 | 42 | 221.74 | 2,040.27 | 309.74 | 1,730.53 |
| 5 | 1,056.79 | 452 | 581.04 | 42 | 346.60 | 2,312.83 | 434.60 | 1,878.23 |
| 6 | 1,156.79 | 347 | 935.48 | 42 | 563.95 | 2,662.27 | 651.95 | 2,010.33 |
| 7 | 1,244.79 | 231 | 1,328.43 | 42 | 781.17 | 3,027.22 | 869.17 | 2,158.06 |
| 8 | 1,319.79 | 115 | 1,556.54 | 42 | 914.23 | 3,214.33 | 1,002.23 | 2,212.10 |
| 9 | 1,384.79 | 0 | 1,679.71 | 418.53 | 986.08 | 3,664.04 | 1,074.08 | 2,589.95 |
| 10 | 1,439.79 | 0 | 1,758.90 | 1,138.11 | 1,032.27 | 4,517.80 | 1,120.27 | 3,397.53 |

### B — Competitive Licensing

**$0.00 per share after the floor**, versus **-$0.65266 unfloored**. Gross profit turns positive in P3, but the business still carries substantial engineering costs and first generates positive owner cash flow in P8. Growth accelerates in P3 as customer-owned trucks reach commercial use, then decelerates through P10 as suppliers compete for repeat orders. The DaaS fee falls from $0.75 to $0.65 per mile. Hardware and support costs fall faster through P8 before rising modestly with support intensity and supplier costs. P5 and P10 revenue are $1.22 billion and $4.13 billion, versus Weigh’s roughly $1.0 billion and $4.0 billion. Retained TaaS adds $187 million in P5 and $137 million in P10. The case reaches viable operating margins, but the discounted funding requirement exceeds the value of the later cash flows. [Stage 02 Weigh, B assumptions and size](C:/Users/Dylan/projects/company-reports/AUR/AUR-20261202T040156Z-f303/02-weigh.md)

| P | TaaS | DaaS | Revenue | Growth | Cost of revenue | Gross profit | R&D | SG&A | SBC included | EBIT | EBIT margin | Cash tax | Net income |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 80.77 | 11.74 | 92.51 | — | 134.20 | -41.69 | 843.58 | 185.45 | 210.67 | -1,070.72 | -1,157.42% | 0 | -1,070.72 |
| 2 | 128.78 | 48.54 | 177.32 | 91.68% | 206.68 | -29.36 | 834.40 | 178 | 205 | -1,041.76 | -587.51% | 0 | -1,041.76 |
| 3 | 163.15 | 228.64 | 391.79 | 120.95% | 368.70 | 23.08 | 809.60 | 165 | 195 | -951.52 | -242.87% | 0 | -951.52 |
| 4 | 183.54 | 527.67 | 711.21 | 81.53% | 593.92 | 117.29 | 724 | 155 | 165 | -761.71 | -107.10% | 0 | -761.71 |
| 5 | 186.91 | 1,036.00 | 1,222.91 | 71.95% | 894.06 | 328.85 | 602.20 | 150 | 145 | -423.35 | -34.62% | 0 | -423.35 |
| 6 | 168.48 | 1,678.08 | 1,846.56 | 51.00% | 1,238.14 | 608.42 | 664.20 | 200 | 165 | -255.78 | -13.85% | 0 | -255.78 |
| 7 | 153.30 | 2,514.04 | 2,667.34 | 44.45% | 1,637.02 | 1,030.32 | 766.20 | 300 | 185 | -35.88 | -1.35% | 3.20 | -39.09 |
| 8 | 155.40 | 3,313.20 | 3,468.60 | 30.04% | 2,008.80 | 1,459.80 | 793.20 | 300 | 210 | 366.60 | 10.57% | 19.50 | 347.10 |
| 9 | 135.00 | 3,805.62 | 3,940.62 | 13.61% | 2,365.65 | 1,574.97 | 854.80 | 440 | 225 | 280.17 | 7.11% | 16.00 | 264.16 |
| 10 | 136.80 | 3,997.50 | 4,134.30 | 4.91% | 2,451.90 | 1,682.40 | 886 | 470 | 240 | 326.40 | 7.89% | 13.22 | 313.18 |

| P | D&A | Physical capex | Δ working capital | Other investment | Net investment | Owner cash flow | PV |
|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 24.47 | 161.17 | -1.82 | 0 | 134.87 | -1,205.59 | -1,099.19 |
| 2 | 44 | 143 | 20.78 | 0 | 119.78 | -1,161.54 | -965.56 |
| 3 | 71 | 130 | 35.38 | 0 | 94.38 | -1,045.90 | -792.70 |
| 4 | 115 | 125 | 34.44 | 0 | 44.44 | -806.15 | -557.07 |
| 5 | 153 | 122 | 43.70 | 0 | 12.70 | -436.06 | -274.73 |
| 6 | 173 | 119 | 43.30 | 0 | -10.70 | -245.08 | -140.78 |
| 7 | 193 | 118 | 43.91 | 0 | -31.09 | -8.00 | -4.19 |
| 8 | 198 | 111 | 44.07 | 0 | -42.93 | 390.03 | 186.24 |
| 9 | 202 | 110 | 25.96 | 31.88 | -34.16 | 298.32 | 129.88 |
| 10 | 90 | 110 | 10.65 | 50.26 | 80.91 | 232.27 | 92.20 |

| P | Net plant | Acquired tech | Current op. assets | Other op. assets | Current op. liabilities | Total assets | Total liabilities | Operating equity |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 362.07 | 615 | 26.10 | 42 | 100.93 | 1,226.17 | 188.93 | 1,037.24 |
| 2 | 469.07 | 607 | 36.28 | 42 | 90.32 | 1,335.35 | 178.32 | 1,157.03 |
| 3 | 550.07 | 585 | 62.01 | 42 | 80.67 | 1,440.08 | 168.67 | 1,251.41 |
| 4 | 615.07 | 530 | 100.35 | 42 | 84.56 | 1,468.41 | 172.56 | 1,295.85 |
| 5 | 669.07 | 445 | 161.75 | 42 | 102.26 | 1,498.82 | 190.26 | 1,308.56 |
| 6 | 715.07 | 345 | 236.59 | 42 | 133.79 | 1,519.66 | 221.79 | 1,297.86 |
| 7 | 755.07 | 230 | 335.08 | 42 | 188.38 | 1,543.15 | 276.38 | 1,266.77 |
| 8 | 783.07 | 115 | 431.23 | 42 | 240.46 | 1,552.30 | 328.46 | 1,223.84 |
| 9 | 806.07 | 0 | 487.87 | 73.88 | 271.14 | 1,548.82 | 359.14 | 1,189.68 |
| 10 | 826.07 | 0 | 511.12 | 124.14 | 283.73 | 1,642.32 | 371.73 | 1,270.59 |

### C — Regional Carrier

**$0.00 per share after the floor**, versus **-$0.21957 unfloored**. Repeat Southwest lanes take gross profit positive in P4. Owner cash flow turns positive in P7 after Aurora cuts platform spending and the historical acquired-technology amortization approaches its end. Revenue growth falls as fleet size approaches 500 trucks. P5 revenue of $157.50 million and P10 revenue of $231.25 million match Weigh’s rounded sizes. The P1 pivot includes a modeled $500 million acquired-technology impairment and $70 million plant impairment. After those charges the modeled P1 loss to common is **$1,410.35 million**. The schedules use normalized earnings and carry the write-downs through book equity. This is a solvent operating pivot conditional on ordinary owner support. [Stage 02 Weigh, C assumptions and size](C:/Users/Dylan/projects/company-reports/AUR/AUR-20261202T040156Z-f303/02-weigh.md) · [Aurora, FY2025 Form 10-K, Note 2, acquired intangibles and long-lived assets](https://www.sec.gov/Archives/edgar/data/1828108/000182810826000016/aur-20251231.htm)

| P | TaaS revenue | Growth | Cost of revenue | Gross profit | R&D | SG&A | SBC included | Normalized EBIT | EBIT margin | Cash tax | Normalized net income |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 38.56 | — | 67.41 | -28.85 | 649.00 | 162.50 | 160.20 | -840.35 | -2,179.19% | 0 | -840.35 |
| 2 | 75.72 | 96.36% | 96.46 | -20.73 | 249.20 | 70 | 75 | -339.93 | -448.93% | 0 | -339.93 |
| 3 | 107.42 | 41.86% | 112.24 | -4.82 | 64.40 | 32 | 22 | -101.22 | -94.23% | 0 | -101.22 |
| 4 | 137.94 | 28.42% | 125.94 | 11.99 | 31.80 | 21 | 8 | -40.81 | -29.58% | 0 | -40.81 |
| 5 | 157.50 | 14.18% | 138.90 | 18.60 | 27.20 | 17 | 5 | -25.60 | -16.25% | 0 | -25.60 |
| 6 | 174.06 | 10.52% | 149.95 | 24.12 | 25.60 | 15 | 4 | -16.48 | -9.47% | 0 | -16.48 |
| 7 | 191.40 | 9.96% | 162.05 | 29.34 | 24.00 | 14 | 4 | -8.66 | -4.52% | 0.34 | -9.00 |
| 8 | 206.34 | 7.81% | 165.42 | 40.92 | 24.40 | 14 | 4 | 2.52 | 1.22% | 0.79 | 1.73 |
| 9 | 223.15 | 8.14% | 181.75 | 41.40 | 24.80 | 14 | 4 | 2.60 | 1.16% | 0.71 | 1.88 |
| 10 | 231.25 | 3.63% | 178.90 | 52.35 | 25.20 | 14 | 4 | 13.15 | 5.69% | 0.53 | 12.62 |

| P | D&A | Physical capex | Δ working capital | Other investment | Net investment | Owner cash flow | PV |
|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 22.89 | 73.98 | 9.63 | 0 | 60.72 | -901.07 | -821.55 |
| 2 | 31 | 44 | 29.70 | 0 | 42.70 | -382.64 | -318.08 |
| 3 | 37 | 45 | 22.41 | 0 | 30.41 | -131.63 | -99.77 |
| 4 | 40 | 42 | 13.67 | 0 | 15.67 | -56.48 | -39.03 |
| 5 | 43 | 40 | 7.19 | 0 | 4.19 | -29.79 | -18.77 |
| 6 | 45 | 38 | 4.33 | 0 | -2.67 | -13.81 | -7.93 |
| 7 | 47 | 37 | 0.43 | 0 | -9.57 | 0.57 | 0.30 |
| 8 | 48 | 36 | 1.12 | 0 | -10.88 | 12.61 | 6.02 |
| 9 | 47 | 35 | 1.26 | 0.33 | -10.41 | 12.29 | 5.35 |
| 10 | 33 | 35 | 0.61 | 0.59 | 3.20 | 9.42 | 3.74 |

| P | Net plant | Acquired tech | Current op. assets | Other op. assets | Current op. liabilities | Total assets | Total liabilities | Operating equity |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 209.47 | 112 | 19.63 | 42 | 83.00 | 564.09 | 171.00 | 393.09 |
| 2 | 230.47 | 104 | 24.09 | 42 | 57.76 | 581.55 | 145.76 | 435.80 |
| 3 | 249.47 | 93 | 27.89 | 42 | 39.15 | 593.36 | 127.15 | 466.21 |
| 4 | 264.47 | 80 | 31.55 | 42 | 29.14 | 599.02 | 117.14 | 481.88 |
| 5 | 276.47 | 65 | 33.90 | 42 | 24.30 | 598.37 | 112.30 | 486.07 |
| 6 | 285.47 | 49 | 35.89 | 42 | 21.96 | 593.35 | 109.96 | 483.39 |
| 7 | 292.47 | 32 | 37.97 | 42 | 23.61 | 585.43 | 111.61 | 473.82 |
| 8 | 297.47 | 15 | 39.76 | 42 | 24.29 | 575.23 | 112.29 | 462.94 |
| 9 | 300.47 | 0 | 41.78 | 42.33 | 25.04 | 565.57 | 113.04 | 452.53 |
| 10 | 302.47 | 0 | 42.75 | 42.92 | 25.41 | 569.14 | 113.41 | 455.73 |

### D — Financial Distress

**$0.00 common recovery**, versus **-$0.00867 per share unfloored**. The middle case resolves in December 2027 after $785 million of cash use from the valuation date and no new financing. This leaves $65.02 million unrestricted at resolution. The estimated $65 million plant realization, $25 million technology proceeds and $12 million other collections take assets available to $167.02 million. Estimated claims are $100 million of working obligations, $55 million of lease settlements, $8 million of other claims and $25 million of wind-down costs. The **$20.98 million shortfall** discounts to **$19.13 million**. The recovery uses the actual expected cash remaining at settlement. The recovery estimates are judgments, with no disclosed bids, termination quotes or wind-down budget. Embark’s merger proxy supports considering residual cash, liabilities, liquidation expense and disposal timing separately. [Aurora, Q3 2026 Form 10-Q, liquidity, other liabilities and leases](https://www.sec.gov/Archives/edgar/data/1828108/000182810826000094/aur-20260930.htm) · [Embark, 2023 merger proxy, Management Liquidation Analysis and Background](https://www.sec.gov/Archives/edgar/data/1827980/000110465923074808/tm2318681-3_defm14a.htm)

### Terminal and equity value reconciliation

The terminal year ends December 1, 2037. Its revenue grows at 3.00%, with P10 operating margin and investment ratios carried forward. The normalized terminal tax rate is 24%. NOPAT equals normalized net income in the terminal year because interest is zero. Terminal net investment equals `g / R × NOPAT`. The finite value of post-P10 tax savings is discounted separately and added to the perpetual value.

| Item | A | B | C |
|---|---:|---:|---:|
| Terminal revenue | 14,968.45 | 4,258.33 | 238.19 |
| Terminal EBIT | 4,313.78 | 336.19 | 13.54 |
| Terminal NOPAT and net income | 3,278.48 | 255.51 | 10.29 |
| `g / R`, NOPAT reinvested | 25.00% | 30.99% | 30.99% |
| Physical capex | 247.20 | 113.30 | 36.05 |
| Less tangible D&A | 190.55 | 92.70 | 33.99 |
| Plus working-capital investment | 21.80 | 6.82 | 0.52 |
| Plus other operating investment | 741.17 | 51.76 | 0.61 |
| Terminal net investment | 819.62 | 79.19 | 3.19 |
| Terminal owner cash flow | 2,458.86 | 176.32 | 7.10 |
| Terminal value at P10 | 36,809.24 | 2,639.52 | 106.34 |
| PV of terminal value | 14,611.08 | 1,047.73 | 42.21 |
| PV of P1–P10 owner cash flows | 4,085.04 | -3,425.90 | -1,289.70 |
| PV of finite post-P10 tax shield | 0 | 188.08 | 12.99 |
| Excess assets | 750.02 | 750.02 | 750.02 |
| Unfloored equity value | 19,446.14 | -1,440.06 | -484.48 |
| Unfloored USD per share | **8.81333** | **-0.65266** | **-0.21957** |
| Floored USD per share | **8.81** | **0.00** | **0.00** |

## Material assumptions and evidence

**Cash and period 1, all going concerns.** September unrestricted liquidity was $1,034 million. I allocated `62/92` of Q4’s $250 million guided cash use and an estimated $23 million of employee equity-tax withholding to October 1 through December 1. The withholding estimate uses the prior quarter’s actual amount. I assumed zero post-September issuance proceeds where proceeds could not be verified. These inputs give $850.02 million of estimated unrestricted December liquidity, of which $100 million is reserved for operations. The reserve is a judgment based on payroll and operating outlays at the then-current scale. The $17 million of restricted cash is excluded, and treasury income and derivative marks are removed from normalized earnings. No separate fair value is assigned to unquantified nonmarketable holdings. For the 30 remaining December days, the model uses `30/92` of a full-quarter estimate of $3 million revenue, $9 million cost of revenue, $212 million R&D, $48 million SG&A, $55 million SBC, $7 million D&A and $58 million physical capex. Revenue follows the revised $9 million FY2026 guidance less the filed $6 million through September. Expenses are based on Q3’s run rate and manufacturing ramp. Capex is the earlier $150 million annual plan less $92 million spent through September. P1 adds `335/365` of the scenario’s calendar 2027 flows. Implied calendar 2027 revenue is **$166.22 million A, $99.73 million B and $40.95 million C**, below the September company plan of about $200 million because of later build timing, different live fleet averages and, in C, the regional pivot. [Aurora, Q3 2026 Form 10-Q, statements and cash balances](https://www.sec.gov/Archives/edgar/data/1828108/000182810826000094/aur-20260930.htm) · [Aurora, Q3 2026 shareholder letter, p. 12](https://ir.aurora.tech/sec-filings/all-sec-filings/content/0001828108-26-000092/aurora26q3shareholderlet.htm) · [Aurora, Q2 2026 shareholder letter, p. 15](https://ir.aurora.tech/sec-filings/all-sec-filings/content/0001828108-26-000075/aurora26q2shareholderlet.htm) · [Aurora, September Investor Day, scaled economics slides](https://ir.aurora.tech/sec-filings/all-sec-filings/content/0001828108-26-000082/auroraanalystinvestorday.htm)

**Unit economics, A–C.** Revenue equals average active trucks × paid miles per truck × realized fee. The first entry in each series is the full calendar 2027 assumption before applying the P1 stub. The remaining entries are P2–P10. Mile figures are thousands per truck. Direct unit cost excludes D&A and incorporates the fuel, site and service burden for TaaS and the hardware, operations and support burden for DaaS. Rates and fleet utilization are judgments. Aurora’s published starting points are about $2 per TaaS mile and $0.85 or more per DaaS mile, with 200,000 and 250,000 annual miles respectively. Kodiak discloses per-mile and per-vehicle charging, including minimums in some contracts, and fleets already have a competing supplier on Aurora’s Dallas–Laredo corridor. Actual comparable DaaS rates and Aurora’s contracted unit costs remain unavailable. [Aurora, September Investor Day, TaaS and DaaS economics](https://ir.aurora.tech/sec-filings/all-sec-filings/content/0001828108-26-000082/auroraanalystinvestorday.htm) · [Kodiak, Q3 2026 Form 10-Q, MD&A Business Model](https://www.sec.gov/Archives/edgar/data/1853138/000162828026071686/kdk-20260930.htm) · [Kodiak, Charger Dallas–Laredo deployment](https://kodiak.ai/news/kodiak-charger-usa-autonomous-trucking-dallas-laredo)

| Applies to | Average active trucks | Paid miles per truck, thousands | Realized fee per mile | Direct cost per mile before D&A |
|---|---|---|---|---|
| A TaaS | 375 / 500 / 500 / 500 / 500 / 450 / 400 / 350 / 300 / 300 | 177 / 190 / 200 / 210 / 215 / 218 / 220 / 220 / 220 / 220 | 2.00 / 2.02 / 2.06 / 2.10 / 2.13 / 2.16 / 2.19 / 2.22 / 2.25 / 2.28 | 2.55 / 1.96 / 1.77 / 1.67 / 1.66 / 1.68 / 1.71 / 1.74 / 1.76 / 1.79 |
| A DaaS | 225 / 2,100 / 6,100 / 14,000 / 24,000 / 39,000 / 55,000 / 64,000 / 69,000 / 72,000 | 175 / 190 / 205 / 215 / 220 / 225 / 230 / 233 / 234 / 235 | 0.85 throughout | 0.70 / 0.54 / 0.44 / 0.38 / 0.35 / 0.34 / 0.337 / 0.337 / 0.353 / 0.36 |
| B TaaS | 270 / 375 / 440 / 460 / 450 / 400 / 350 / 350 / 300 / 300 | 161 / 170 / 180 / 190 / 195 / 195 / 200 / 200 / 200 / 200 | Same TaaS fee as A | 2.65 / 2.15 / 1.95 / 1.87 / 1.84 / 1.87 / 1.92 / 1.96 / 2.00 / 2.04 |
| B DaaS | 110 / 400 / 1,800 / 4,100 / 8,000 / 12,800 / 19,100 / 25,100 / 28,700 / 30,000 | 155 / 164 / 174 / 180 / 185 / 190 / 195 / 200 / 204 / 205 | 0.75 / 0.74 / 0.73 / 0.715 / 0.70 / 0.69 / 0.675 / 0.66 / 0.65 / 0.65 | 0.73 / 0.61 / 0.52 / 0.46 / 0.41 / 0.39 / 0.36 / 0.34 / 0.355 / 0.37 |
| C TaaS | 130 / 225 / 300 / 365 / 400 / 430 / 455 / 475 / 495 / 500 | 150 / 158 / 165 / 171 / 175 / 176 / 179 / 181 / 184 / 185 | 2.10 / 2.13 / 2.17 / 2.21 / 2.25 / 2.30 / 2.35 / 2.40 / 2.45 / 2.50 | 2.80 / 2.10 / 1.73 / 1.55 / 1.53 / 1.54 / 1.56 / 1.51 / 1.62 / 1.72 |

**Operating expenses and margin, A–C.** The starting point is $27 million of trailing cost of revenue on $7 million of revenue, plus $803 million of R&D and $182 million of SG&A. Early gross losses reflect the cost of running small fleets. A’s P10 gross margin of 56.5% sits near Aurora’s approximately 60% adjusted target, but A retains $2,674 million of R&D and $1,350 million of SG&A as it supports a broader footprint, continued releases and OEM relationships. This brings operating margin to 28.82%. B still spreads engineering and support across rising volume, but earns a narrower spread on each DaaS mile and reaches a 7.89% operating margin. C’s 5.69% margin requires dense, repeat freight, a $0.78 spread per paid mile before depreciation and recurring R&D and SG&A of $39.20 million combined. That exceeds the broad truckload margin measured by ATRI and depends on the modeled driver-labor savings and the much smaller overhead base. C’s P10 reported operating margin increases partly because acquired-technology amortization ends. Its recurring freight margin fades from the P8 level. [Aurora, FY2025 Form 10-K and Q3 2026 Form 10-Q, statements and MD&A](https://www.sec.gov/Archives/edgar/data/1828108/000182810826000094/aur-20260930.htm) · [Aurora, September Investor Day, 2030 Vision and cost slides](https://ir.aurora.tech/sec-filings/all-sec-filings/content/0001828108-26-000082/auroraanalystinvestorday.htm) · [ATRI, 2026 Operational Costs release, 2025 cost and margin results](https://truckingresearch.org/2026/07/new-atri-report-details-accelerating-costs-and-low-profitability-despite-cuts/)

**Physical capex, D&A and operating capital, A–C.** The forecast starts from $100 million of trailing cash capex and $31 million of D&A. Physical capex reaches **$240 million A, $110 million B and $35 million C** in P10. A and B continue investing in test fleet, systems and operating infrastructure while customers or suppliers own most deployed hardware. Physical capex at maturity is 1.65% of revenue in A and 2.66% in B, above management’s sub-1% illustration. C retains the tractors and terminals and therefore spends 15.1% of P10 revenue on physical capex. Werner’s disclosed tractor, trailer and property replacement lives support keeping a recurring fleet investment burden. Tangible D&A reaches **$185 million A, $90 million B and $33 million C**. Sixty percent of tangible D&A and all acquired-technology amortization run through cost of revenue, with the remaining tangible D&A in R&D. Acquired technology begins at $617 million and amortizes to zero in P9, after C’s impairment. Opening net operating working capital is -$73 million, including accrued compensation, which runs off as the commercial receivables and operating payables grow. Mature net working-capital ratios are **5.0% A, 5.5% B and 7.5% C**. Gross current operating assets are modeled at $15 million plus 12% of sales. Aurora’s standard invoice term is 30 days. Operating leases and their related payments stay in operations. The fixed lease balances represent renewed core facilities, with variable site costs in operating expenses. The latest statements show no funded debt or separately disclosed pension obligation. [Aurora, FY2025 Form 10-K, Notes 2, 8 and 12](https://www.sec.gov/Archives/edgar/data/1828108/000182810826000016/aur-20251231.htm) · [Aurora, Q3 2026 Form 10-Q, Notes 3, 8 and 9](https://www.sec.gov/Archives/edgar/data/1828108/000182810826000094/aur-20260930.htm) · [Werner, FY2025 Form 10-K, Note 1, property and equipment useful lives](https://www.sec.gov/Archives/edgar/data/793074/000079307426000071/wern-20251231.htm)

**Growth and reinvestment beyond P10, A–C.** P10 growth is 4.76%, 4.91% and 3.63% respectively. All three fit a ten-period forecast. A already serves a material fraction of plausible autonomous freight miles by P10, B faces multiple suppliers and rate pressure, and C approaches its regional fleet ceiling. Nominal `g = 3%` reflects modest real freight growth plus inflation, consistent with FHWA’s 1.3% combination-truck mileage growth baseline and the Fed’s 2% long-run PCE objective. At maturity the model uses the required `g / R` rule. To preserve physical capex, D&A and working-capital ratios, it phases in the remaining net operating investment in P9 and P10. The residual is largest in A, where it reaches **$719.58 million** in P10. It represents additional deployment capital needed to earn the assumed incremental return, potentially including supplier support assets, integration capital and operating deposits. The amount follows from the terminal-return assumption. It is an economic investment allowance with no corresponding disclosed purchase commitment. Recurring R&D is already charged to income. [FHWA, 2026 VMT Forecast, Table 3](https://highways.dot.gov/media/287391) · [Federal Reserve, September 2026 projections, longer-run PCE inflation](https://www.federalreserve.gov/monetarypolicy/fomcprojtabl20260916.htm) · [AUMOVIO, Aurora partnership, hardware implementation and lifecycle services](https://www.aumovio.com/en/solutions/driver-assistance/automated-assisted-driving/autonomous-trucks/aurora-partnership.html)

**Cash taxes, A–C.** Historical reported tax expense is approximately zero at the observed losses. The mature tax rate is **21% federal plus 3% effective state**. FY2025 disclosed federal NOLs of $2,688 million and federal research credits of $248 million. The usable modeled opening pools are **$2,150.4 million of NOLs** and **$161.2 million of credits**, after judgment haircuts for acquisition limits and missing tax vintages. The model uses opening NOLs first, adds forecast tax losses and limits annual federal NOL shelter to 80% of taxable income. The federal credit offset is capped at 75% of remaining federal tax as an approximation. Acquired-technology amortization is treated as nondeductible. Separate state tax assets are excluded because usable vintage, apportionment and limitation details are unavailable. A uses its modeled federal pools by P7. At P10, B has $1,124.57 million of modeled opening NOLs, $4,232.83 million of new NOLs and $120.81 million of opening credits left. C has $2,103.52 million, $1,296.39 million and $159.35 million respectively. The model conservatively stops crediting the remaining historical pools after P10, near the start of disclosed federal expirations, and values only the finite subsequent use of modeled new NOLs. [Aurora, FY2025 Form 10-K, Note 11 and NOL risk factor](https://www.sec.gov/Archives/edgar/data/1828108/000182810826000016/aur-20251231.htm) · [IRS, Publication 542, corporate rate](https://www.irs.gov/publications/p542) · [IRS, Form 1120 instructions, NOL deduction](https://www.irs.gov/instructions/i1120) · [IRS, Form 3800 instructions, general business credit limit](https://www.irs.gov/instructions/i3800)

**Financing, share count and return benchmark.** Owners fund all negative owner cash flow at the common discount rate, without a forecast share issuance. The gross diluted proxy combines the October 21 legal count of 2,020.447857 million Class A-equivalent shares and the September balance of 186 million RSUs and options. Future option strike proceeds are excluded. The sponsor earnout remains within the outstanding base and is not deducted again as financing debt. Operating invested capital, excluding unrestricted excess assets and restricted cash and including the $100 million operating reserve, was **$808 million at September 2025** and **$868 million at September 2026**. Trailing operating loss of $1,005 million, at zero historical operating tax, gives **-119.93% historical ROIC** on the $838 million average. This measures the development-stage losses against booked operating assets. A’s incremental return of 12.00% is a judgment grounded in the January 2026 U.S. Auto Parts benchmark of 12.41% after tax unadjusted and 11.79% after tax lease-adjusted. The analogy is repeat supply into qualified automotive platforms. B and C earn `r` on terminal incremental investment. [Aurora, Q3 2025 Form 10-Q, balance sheet and Note 4](https://www.sec.gov/Archives/edgar/data/1828108/000182810825000157/aur-20250930.htm) · [Aurora, Q3 2026 Form 10-Q, cover, balance sheet, Notes 4, 6 and 10](https://www.sec.gov/Archives/edgar/data/1828108/000182810826000094/aur-20260930.htm) · [Damodaran, U.S. Return on Capital by Sector, January 2026, Auto Parts row](https://pages.stern.nyu.edu/adamodar/New_Home_Page/datafile/roc.html)

All linked external sources were retrieved December 1, 2026. The [PowerShell model](C:/Users/Dylan/projects/company-reports/AUR/AUR-20261202T040156Z-f303/workings/03-model-owner-dcf.ps1) keeps inputs at the top, uses decimal arithmetic, and builds discount factors by repeated multiplication. A known check returned exactly 100 for 121 discounted two years at 10%. The sensitivity holds P8 recurring operating margin, physical capex, tangible D&A and working-capital ratios for P9 onward, while the finite acquired-technology balance amortizes on its original schedule. Rate sensitivities keep A’s benchmark return fixed and set `R` equal to the changed `r` for B and C. Outcome probabilities and the valuation date are unchanged from Weigh.

## Persistence

| ID | Last period and its operating margin | What the margin rests on | Moat beyond it | Return on new capital `R` | Benchmark or peer for `R` |
|---|---|---|---|---:|---|
| A | P10, **28.82%** | DaaS at $0.85 with $0.36 direct cost per paid mile, 56.5% consolidated gross margin, and continued engineering, OEM and service expense | Conditional repeat OEM qualification and fleet integration endure through replacement cycles. A limited premium reflects continued competition. | **12.00%** | Damodaran January 2026 U.S. Auto Parts after-tax ROIC, 12.41% unadjusted and 11.79% lease-adjusted. [Benchmark](https://pages.stern.nyu.edu/adamodar/New_Home_Page/datafile/roc.html) |
| B | P10, **7.89%** | DaaS at $0.65 and $0.37 direct cost per paid mile, with savings shared and multi-platform R&D and support maintained | None | **9.68%** | — |
| C | P10, **5.69%** | $2.50 haul fee and $1.72 direct cost per paid mile, with fleet replacement and a smaller regional engineering base | None | **9.68%** | — |

## Sensitivities

USD per AUR share. Unfloored figures appear in parentheses where the equity floor binds.

| ID | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at the pre-fade year |
|---|---:|---:|---:|---:|
| A | 10.94 | 7.26 | 8.81 | 10.46 |
| B | 0.00 (-0.560) | 0.00 (-0.720) | 0.00 (-0.653) | 0.00 (-0.215) |
| C | 0.00 (-0.222) | 0.00 (-0.216) | 0.00 (-0.220) | 0.00 (-0.202) |
| D | 0.00 | 0.00 | 0.00 | — |

## Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| A | Factory Standard | 0.20 | $8.81 |
| B | Competitive Licensing | 0.35 | $0.00 |
| C | Regional Carrier | 0.20 | $0.00 |
| D | Financial Distress | 0.25 | $0.00 |
| | **Probability-weighted model value** | **1.00** | **$1.76** |