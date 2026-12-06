Constants — `r = 9.2600% = 4.8500%` U.S. Treasury 10-year nominal par yield (November 25, 2026) `[S1]` + `4.4100%` Damodaran implied U.S. ERP, trailing-12-month adjusted payout (November 1, 2026) `[S2]`; valuation date `November 26, 2026`; diluted Class A-equivalent units `271,713,028`; estimated excess assets `$1,756.969m`; debt share `L = 5.5702%`; financial figures are USD millions except per-share amounts.

# Quantinuum Inc. (Nasdaq: QNT) — Model

`[S]` means sourced, `[D]` derived, and `[J]` judgment. Forecast inputs are judgments unless identified otherwise. Periods end each November 26, with P1 ending November 26, 2027. The audit calculation is in [03-model-dcf.ps1](C:/Users/Dylan/projects/company-reports/QNT/QNT-20261127T021714Z-69f5/workings/03-model-dcf.ps1).

## Method and starting position

The model uses owner cash flow:

`normalized net income to common + D&A − capex − working-capital investment − other reinvestment + net borrowing`.

SBC remains an expense and is never added back. Interest income from excess cash is excluded. Owners fund shortfalls at `r` without issuing shares, so the diluted count remains constant even in outcomes whose real-world financing could involve dilution.

Estimated valuation-date cash is `$1,856.969m [D]`: September 30 cash of `$1,936.114m [S]` less `$79.145m [D]`, representing 57/91 of Q3 cash use of `$126.355m`—`$100.827m` operating cash use plus `$25.528m` capex, both derived from the six- and nine-month cash-flow statements. A `$100.000m [J]` minimum operating balance leaves `$1,756.969m` excess. No post-quarter CHIPS draw, interest receipt, or other undisclosed cash movement is assumed. [S3][S4]

Financing debt is `$63.926m [D]`: `$4.607m` current license payable, `$55.345m` non-current license payable, and `$3.974m` accrued license interest. The license was initially recorded at the `$70m` present value of ten annual `$10m` payments; a `7.07% [D]` financing rate reproduces `$70.009m` of present value. Operating leases are operating liabilities; the licensed-technology payable is financing. No pension liability is disclosed. [S3][S6]

Latest invested capital is `$1,147.648m [D] = $2,919.836m equity + $63.926m financing debt − $1,836.114m balance-sheet excess cash`. Thus `L = 5.5702%`. Normalized TTM EBIT of `−$398.746m` divided by this capital produces historical ROIC of `−34.74% [D]`.

The diluted count is `265,816,057` issued economic Class A equivalents—`45,555,575` Class A plus `220,260,482` paired Class B/Common Units—plus `5,774,180` unvested RSUs and `122,791` options, or `271,713,028 [D]`. The options are included in full because applying the treasury-stock method would require the prohibited use of QNT’s market price. Unmeasured performance awards for 2027–2029 remain a limitation. [S3]

## O1 — Platform Standard

This outcome assumes QCCD reaches useful fault tolerance, Nexus captures the application relationship, and cloud distribution does not commoditize Quantinuum. Service revenue therefore becomes the dominant stream, while hardware remains an enabling rather than controlling source of economics. Its probability remains `0.20`.

Gross margin is before D&A and SBC, which are separately expensed. Revenue growth slows to `5.12%` by P10, within 1.62 percentage points of terminal `g = 3.50%`.

### Income and owner-cash-flow schedule

USD millions.

| P | Service | Hardware | Revenue | Gross profit | R&D | S&M | G&A | SBC | D&A | EBIT | Interest | Cash tax | Net income | Capex | ΔWC | Other reinvest. | Net borrowing | Owner CF | PV owner CF |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 53.150 | 14.928 | 68.078 | 43.380 | 310.000 | 55.000 | 75.000 | 110.000 | 40.000 | -546.620 | 4.520 | 0.000 | -551.140 | 100.000 | 19.504 | 20.000 | 5.543 | -645.102 | -590.428 |
| 2 | 100.000 | 30.000 | 130.000 | 84.500 | 360.000 | 75.000 | 85.000 | 100.000 | 55.000 | -590.500 | 4.911 | 0.000 | -595.411 | 140.000 | 6.254 | 25.000 | 6.476 | -705.190 | -590.723 |
| 3 | 205.000 | 55.000 | 260.000 | 176.400 | 430.000 | 110.000 | 100.000 | 95.000 | 75.000 | -633.600 | 5.369 | 0.000 | -638.969 | 190.000 | 14.300 | 30.000 | 8.873 | -789.396 | -605.217 |
| 4 | 410.000 | 90.000 | 500.000 | 355.400 | 500.000 | 160.000 | 120.000 | 95.000 | 105.000 | -624.600 | 5.997 | 0.000 | -630.597 | 260.000 | 24.000 | 35.000 | 11.920 | -832.676 | -584.294 |
| 5 | 720.000 | 130.000 | 850.000 | 625.400 | 540.000 | 220.000 | 145.000 | 100.000 | 140.000 | -519.600 | 6.839 | 0.000 | -526.439 | 330.000 | 35.000 | 40.000 | 14.761 | -776.678 | -498.810 |
| 6 | 1,080.000 | 170.000 | 1,250.000 | 942.800 | 550.000 | 260.000 | 160.000 | 100.000 | 170.000 | -297.200 | 7.883 | 0.000 | -305.083 | 380.000 | 40.000 | 45.000 | 16.432 | -583.651 | -343.073 |
| 7 | 1,450.000 | 200.000 | 1,650.000 | 1,273.000 | 530.000 | 270.000 | 165.000 | 100.000 | 185.000 | 23.000 | 9.045 | 0.000 | 13.955 | 400.000 | 40.000 | 45.000 | 16.711 | -269.334 | -144.898 |
| 8 | 1,730.000 | 220.000 | 1,950.000 | 1,513.200 | 500.000 | 260.000 | 160.000 | 95.000 | 190.000 | 308.200 | 10.226 | 0.000 | 297.974 | 390.000 | 30.000 | 40.000 | 15.039 | 43.013 | 21.179 |
| 9 | 1,920.000 | 230.000 | 2,150.000 | 1,675.600 | 450.000 | 245.000 | 150.000 | 90.000 | 185.000 | 555.600 | 11.289 | 0.000 | 544.311 | 360.000 | 20.000 | 35.000 | 12.811 | 327.122 | 147.421 |
| 10 | 2,020.000 | 240.000 | 2,260.000 | 1,764.400 | 400.000 | 230.000 | 140.000 | 90.000 | 180.000 | 724.400 | 12.195 | 0.000 | 712.205 | 330.000 | 11.000 | 30.000 | 10.639 | 531.844 | 219.367 |

### Operating-balance-sheet roll

Operating cash is held at `$100m`. Total assets also include working-capital assets, PP&E, intangibles, fixed `$771.506m` book goodwill, operating ROU assets, and other operating assets. Owner capital is the balancing funding account under the no-share-issuance convention.

| P | Net working capital | Total operating assets | Operating liabilities | Financing debt | Owner capital | Balance check |
|---:|---:|---:|---:|---:|---:|---:|
| 1 | 5.446 | 1,237.597 | 15.658 | 69.469 | 1,152.470 | 0.000 |
| 2 | 11.700 | 1,369.331 | 29.900 | 75.944 | 1,263.487 | 0.000 |
| 3 | 26.000 | 1,561.131 | 59.800 | 84.817 | 1,416.514 | 0.000 |
| 4 | 50.000 | 1,835.131 | 115.000 | 96.738 | 1,623.393 | 0.000 |
| 5 | 85.000 | 2,187.631 | 195.500 | 111.499 | 1,880.632 | 0.000 |
| 6 | 125.000 | 2,582.631 | 287.500 | 127.931 | 2,167.200 | 0.000 |
| 7 | 165.000 | 2,982.631 | 379.500 | 144.641 | 2,458.490 | 0.000 |
| 8 | 195.000 | 3,330.604 | 448.500 | 159.681 | 2,722.423 | 0.000 |
| 9 | 215.000 | 3,649.604 | 494.500 | 172.492 | 2,982.612 | 0.000 |
| 10 | 226.000 | 3,910.104 | 519.800 | 183.131 | 3,207.173 | 0.000 |

### Terminal value and result

P10 operating margin is `32.0531%`. P11 revenue is `$2,339.100m`, EBIT `$749.754m`, NOPAT `$569.813m`, and net income `$559.973m`. Because this outcome alone carries the research-stage customer-captivity/full-stack moat beyond P10, `R = 15.00%`, conservatively below Damodaran’s January 2026 `29.32%` U.S. software-system-and-application return on capital benchmark. [S12] The P11 reinvestment share is `g/R = 23.3333%`, producing `$132.956m` net investment, `$7.406m` borrowing, and `$434.423m` owner cash flow.

| Component | Value |
|---|---:|
| PV of P1–P10 owner cash flow | -$2,969.475m |
| Terminal value at P10 | $7,542.059m |
| PV of terminal value | $3,110.842m |
| Operating equity value | $141.367m |
| Excess assets | $1,756.969m |
| Unfloored equity value | $1,898.335m |
| Unfloored/floored value per share | **$6.99 / $6.99** |

## O2 — Compute Leader

QCCD succeeds technically, but cloud platforms, portability and customer multi-sourcing prevent a platform toll. Revenue remains approximately half systems and half services by P10, and installation, support and continuing hardware development constrain margins. Probability remains `0.25`.

P10 revenue growth is `4.81%`, within 1.81 percentage points of `g = 3.00%`.

### Income and owner-cash-flow schedule

| P | Service | Hardware | Revenue | Gross profit | R&D | S&M | G&A | SBC | D&A | EBIT | Interest | Cash tax | Net income | Capex | ΔWC | Other reinvest. | Net borrowing | Owner CF | PV owner CF |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 46.821 | 15.832 | 62.653 | 37.029 | 300.000 | 50.000 | 70.000 | 105.000 | 40.000 | -527.971 | 4.520 | 0.000 | -532.490 | 90.000 | 20.323 | 15.000 | 4.753 | -613.061 | -561.103 |
| 2 | 65.000 | 40.000 | 105.000 | 55.450 | 320.000 | 60.000 | 75.000 | 95.000 | 50.000 | -544.550 | 4.856 | 0.000 | -549.406 | 110.000 | 5.285 | 18.000 | 4.639 | -628.051 | -526.105 |
| 3 | 105.000 | 75.000 | 180.000 | 94.950 | 340.000 | 75.000 | 82.000 | 85.000 | 65.000 | -552.050 | 5.184 | 0.000 | -557.234 | 140.000 | 10.050 | 20.000 | 5.851 | -656.432 | -503.276 |
| 4 | 165.000 | 135.000 | 300.000 | 155.850 | 360.000 | 95.000 | 90.000 | 80.000 | 80.000 | -549.150 | 5.597 | 0.000 | -554.747 | 170.000 | 14.400 | 22.000 | 7.041 | -674.107 | -473.025 |
| 5 | 240.000 | 220.000 | 460.000 | 241.600 | 370.000 | 115.000 | 100.000 | 75.000 | 100.000 | -518.400 | 6.095 | 0.000 | -524.495 | 210.000 | 19.200 | 25.000 | 8.589 | -670.106 | -430.365 |
| 6 | 330.000 | 320.000 | 650.000 | 343.500 | 360.000 | 125.000 | 105.000 | 70.000 | 120.000 | -436.500 | 6.702 | 0.000 | -443.202 | 230.000 | 22.800 | 25.000 | 8.790 | -592.213 | -348.105 |
| 7 | 415.000 | 405.000 | 820.000 | 440.850 | 330.000 | 125.000 | 100.000 | 65.000 | 125.000 | -304.150 | 7.324 | 0.000 | -311.474 | 220.000 | 20.400 | 22.000 | 7.653 | -441.220 | -237.371 |
| 8 | 480.000 | 470.000 | 950.000 | 515.100 | 280.000 | 115.000 | 90.000 | 60.000 | 120.000 | -149.900 | 7.865 | 0.000 | -157.765 | 190.000 | 15.600 | 18.000 | 5.771 | -255.594 | -125.852 |
| 9 | 520.000 | 520.000 | 1,040.000 | 566.800 | 235.000 | 100.000 | 78.000 | 55.000 | 110.000 | -11.200 | 8.273 | 0.000 | -19.473 | 155.000 | 10.800 | 15.000 | 3.944 | -86.329 | -38.905 |
| 10 | 545.000 | 545.000 | 1,090.000 | 599.500 | 200.000 | 90.000 | 70.000 | 50.000 | 100.000 | 89.500 | 8.552 | 0.000 | 80.948 | 130.000 | 6.000 | 12.000 | 2.674 | 35.622 | 14.693 |

### Operating-balance-sheet roll

| P | Net working capital | Total operating assets | Operating liabilities | Financing debt | Owner capital | Balance check |
|---:|---:|---:|---:|---:|---:|---:|
| 1 | 6.265 | 1,222.060 | 14.410 | 68.679 | 1,138.971 | 0.000 |
| 2 | 11.550 | 1,315.931 | 24.150 | 73.318 | 1,218.463 | 0.000 |
| 3 | 21.600 | 1,439.731 | 41.400 | 79.169 | 1,319.162 | 0.000 |
| 4 | 36.000 | 1,596.131 | 69.000 | 86.210 | 1,440.921 | 0.000 |
| 5 | 55.200 | 1,790.331 | 105.800 | 94.799 | 1,589.732 | 0.000 |
| 6 | 78.000 | 1,995.631 | 149.500 | 103.589 | 1,742.542 | 0.000 |
| 7 | 98.400 | 2,175.531 | 188.600 | 111.242 | 1,875.689 | 0.000 |
| 8 | 114.000 | 2,325.604 | 218.500 | 117.013 | 1,990.091 | 0.000 |
| 9 | 124.800 | 2,447.904 | 239.200 | 120.957 | 2,087.747 | 0.000 |
| 10 | 130.800 | 2,536.404 | 250.700 | 123.630 | 2,162.074 | 0.000 |

### Terminal value and result

P10 margin is `8.2110%`. With no structural moat, `R = r = 9.2600%`; `g/R = 32.3974%`. P11 revenue is `$1,122.700m`, NOPAT `$70.061m`, net investment `$22.698m`, borrowing `$1.264m`, and owner cash flow `$41.984m`.

| Component | Value |
|---|---:|
| PV of P1–P10 owner cash flow | -$3,229.415m |
| Terminal value at P10 | $670.674m |
| PV of terminal value | $276.630m |
| Operating equity value | -$2,952.785m |
| Excess assets | $1,756.969m |
| Unfloored equity value | -$1,195.816m |
| Unfloored/floored value per share | **-$4.40 / $0.00** |

Technical success without customer captivity is therefore insufficient in this middle case: continued system and R&D spending consumes more present value than the eventual low-margin supplier franchise and existing excess cash.

## O3 — Research Franchise

Commercial quantum advantage remains delayed industry-wide, but sovereign, national-laboratory and enterprise-research demand persists. Management ultimately reduces the cost base to a small specialist operation. Probability remains `0.30`.

P10 revenue growth is `4.10%`, within 1.60 percentage points of `g = 2.50%`.

### Income and owner-cash-flow schedule

| P | Service | Hardware | Revenue | Gross profit | R&D | S&M | G&A | SBC | D&A | EBIT | Interest | Cash tax | Net income | Capex | ΔWC | Other reinvest. | Net borrowing | Owner CF | PV owner CF |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 48.629 | 7.695 | 56.324 | 35.195 | 270.000 | 45.000 | 65.000 | 100.000 | 38.000 | -482.805 | 4.520 | 0.000 | -487.325 | 70.000 | 17.437 | 10.000 | 3.311 | -543.451 | -497.393 |
| 2 | 58.000 | 14.000 | 72.000 | 42.840 | 260.000 | 44.000 | 60.000 | 90.000 | 40.000 | -451.160 | 4.754 | 0.000 | -455.914 | 65.000 | 1.661 | 8.000 | 1.931 | -488.644 | -409.326 |
| 3 | 70.000 | 18.000 | 88.000 | 52.940 | 245.000 | 43.000 | 55.000 | 80.000 | 42.000 | -412.060 | 4.890 | 0.000 | -416.950 | 60.000 | 2.000 | 6.000 | 1.448 | -441.502 | -338.492 |
| 4 | 82.000 | 23.000 | 105.000 | 62.820 | 225.000 | 42.000 | 50.000 | 70.000 | 44.000 | -368.180 | 4.993 | 0.000 | -373.173 | 55.000 | 1.360 | 5.000 | 0.967 | -389.566 | -273.360 |
| 5 | 97.000 | 28.000 | 125.000 | 76.000 | 205.000 | 42.000 | 48.000 | 60.000 | 46.000 | -325.000 | 5.061 | 0.000 | -330.061 | 50.000 | 1.600 | 4.000 | 0.535 | -339.126 | -217.799 |
| 6 | 112.000 | 33.000 | 145.000 | 88.230 | 185.000 | 42.000 | 46.000 | 52.000 | 48.000 | -284.770 | 5.099 | 0.000 | -289.869 | 45.000 | 1.600 | 3.000 | 0.089 | -291.380 | -171.274 |
| 7 | 127.000 | 38.000 | 165.000 | 100.560 | 100.000 | 30.000 | 35.000 | 30.000 | 35.000 | -129.440 | 5.105 | 0.000 | -134.545 | 40.000 | 1.600 | 3.000 | 0.535 | -143.610 | -77.260 |
| 8 | 140.000 | 42.000 | 182.000 | 111.300 | 75.000 | 24.000 | 30.000 | 22.000 | 30.000 | -69.700 | 5.143 | 0.000 | -74.843 | 34.000 | 1.360 | 2.000 | 0.410 | -81.793 | -40.274 |
| 9 | 150.000 | 45.000 | 195.000 | 119.250 | 58.000 | 19.000 | 26.000 | 16.000 | 24.000 | -23.750 | 5.172 | 0.000 | -28.922 | 28.000 | 1.040 | 2.000 | 0.392 | -35.570 | -16.030 |
| 10 | 156.000 | 47.000 | 203.000 | 124.070 | 45.000 | 15.000 | 22.000 | 12.000 | 20.000 | 10.070 | 5.200 | 0.000 | 4.870 | 24.000 | 0.640 | 2.000 | 0.370 | -1.400 | -0.577 |

### Operating-balance-sheet roll

| P | Net working capital | Total operating assets | Operating liabilities | Financing debt | Owner capital | Balance check |
|---:|---:|---:|---:|---:|---:|---:|
| 1 | 3.379 | 1,194.592 | 12.955 | 67.237 | 1,114.400 | 0.000 |
| 2 | 5.040 | 1,233.171 | 16.560 | 69.167 | 1,147.444 | 0.000 |
| 3 | 7.040 | 1,263.171 | 20.240 | 70.616 | 1,172.315 | 0.000 |
| 4 | 8.400 | 1,284.781 | 24.150 | 71.583 | 1,189.048 | 0.000 |
| 5 | 10.000 | 1,299.381 | 28.750 | 72.117 | 1,198.514 | 0.000 |
| 6 | 11.600 | 1,305.981 | 33.350 | 72.207 | 1,200.424 | 0.000 |
| 7 | 13.200 | 1,320.581 | 37.950 | 72.741 | 1,209.890 | 0.000 |
| 8 | 14.560 | 1,332.191 | 41.860 | 73.151 | 1,217.180 | 0.000 |
| 9 | 15.600 | 1,342.481 | 44.850 | 73.543 | 1,224.088 | 0.000 |
| 10 | 16.240 | 1,351.894 | 46.690 | 73.913 | 1,231.291 | 0.000 |

### Terminal value and result

P10 margin is `4.9606%`. With no moat beyond P10, `R = r`; `g/R = 26.9978%`. P11 revenue is `$208.075m`, NOPAT `$7.845m`, net investment `$2.118m`, borrowing `$0.118m`, and owner cash flow `$1.873m`.

| Component | Value |
|---|---:|
| PV of P1–P10 owner cash flow | -$2,041.787m |
| Terminal value at P10 | $27.709m |
| PV of terminal value | $11.429m |
| Operating equity value | -$2,030.358m |
| Excess assets | $1,756.969m |
| Unfloored equity value | -$273.389m |
| Unfloored/floored value per share | **-$1.01 / $0.00** |

The result does not reclassify O3 as default: it says that the required owner funding exceeds the franchise’s discounted cash value under the model’s constant-share convention. In reality, strategic or equity funding could preserve operations while redistributing value among shareholders.

## O4 — Modality Eclipse

QCCD loses technically or economically, hardware investment is curtailed, and Quantinuum pivots toward software, licensing, security and specialist services. Probability remains `0.20`.

P10 revenue growth is `3.70%`, within 1.70 percentage points of `g = 2.00%`.

### Income and owner-cash-flow schedule

| P | Service | Hardware | Revenue | Gross profit | R&D | S&M | G&A | SBC | D&A | EBIT | Interest | Cash tax | Net income | Capex | ΔWC | Other reinvest. | Net borrowing | Owner CF | PV owner CF |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 39.588 | 4.079 | 43.667 | 28.120 | 250.000 | 40.000 | 60.000 | 95.000 | 38.000 | -454.880 | 4.520 | 0.000 | -459.400 | 55.000 | 16.241 | 8.000 | 2.297 | -498.344 | -456.108 |
| 2 | 33.000 | 5.000 | 38.000 | 24.260 | 180.000 | 30.000 | 45.000 | 75.000 | 35.000 | -340.740 | 4.682 | 0.000 | -345.422 | 35.000 | -0.283 | 5.000 | 0.263 | -349.876 | -293.084 |
| 3 | 30.000 | 2.000 | 32.000 | 22.300 | 120.000 | 22.000 | 35.000 | 55.000 | 30.000 | -239.700 | 4.701 | 0.000 | -244.401 | 20.000 | -0.300 | 3.000 | -0.407 | -237.507 | -182.093 |
| 4 | 34.000 | 1.000 | 35.000 | 25.500 | 80.000 | 18.000 | 30.000 | 40.000 | 25.000 | -167.500 | 4.672 | 0.000 | -172.172 | 15.000 | 0.150 | 3.000 | -0.382 | -165.703 | -116.275 |
| 5 | 42.000 | 0.000 | 42.000 | 31.920 | 60.000 | 16.000 | 25.000 | 30.000 | 20.000 | -119.080 | 4.645 | 0.000 | -123.725 | 12.000 | 0.350 | 2.000 | -0.315 | -118.390 | -76.034 |
| 6 | 52.000 | 0.000 | 52.000 | 40.040 | 48.000 | 15.000 | 23.000 | 24.000 | 17.000 | -86.960 | 4.623 | 0.000 | -91.583 | 10.000 | 0.500 | 2.000 | -0.251 | -87.333 | -51.335 |
| 7 | 63.000 | 0.000 | 63.000 | 49.140 | 38.000 | 14.000 | 21.000 | 19.000 | 15.000 | -57.860 | 4.605 | 0.000 | -62.465 | 9.000 | 0.550 | 2.000 | -0.192 | -59.207 | -31.853 |
| 8 | 73.000 | 0.000 | 73.000 | 56.940 | 30.000 | 13.000 | 19.000 | 15.000 | 13.000 | -33.060 | 4.591 | 0.000 | -37.651 | 8.000 | 0.500 | 1.000 | -0.195 | -34.346 | -16.912 |
| 9 | 81.000 | 0.000 | 81.000 | 63.180 | 24.000 | 12.000 | 18.000 | 12.000 | 11.000 | -13.820 | 4.577 | 0.000 | -18.397 | 7.000 | 0.400 | 1.000 | -0.145 | -15.942 | -7.185 |
| 10 | 84.000 | 0.000 | 84.000 | 65.520 | 20.000 | 9.000 | 14.000 | 8.000 | 10.000 | 4.520 | 4.567 | 0.000 | -0.047 | 10.000 | 0.150 | 1.000 | 0.064 | -1.133 | -0.467 |

### Operating-balance-sheet roll

| P | Net working capital | Total operating assets | Operating liabilities | Financing debt | Owner capital | Balance check |
|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2.183 | 1,173.231 | 10.043 | 66.223 | 1,096.964 | 0.000 |
| 2 | 1.900 | 1,176.531 | 8.740 | 66.486 | 1,101.305 | 0.000 |
| 3 | 1.600 | 1,167.731 | 7.360 | 66.079 | 1,094.292 | 0.000 |
| 4 | 1.750 | 1,161.631 | 8.050 | 65.698 | 1,087.883 | 0.000 |
| 5 | 2.100 | 1,157.731 | 9.660 | 65.383 | 1,082.688 | 0.000 |
| 6 | 2.600 | 1,155.731 | 11.960 | 65.132 | 1,078.639 | 0.000 |
| 7 | 3.150 | 1,155.031 | 14.490 | 64.940 | 1,075.601 | 0.000 |
| 8 | 3.650 | 1,154.031 | 16.790 | 64.745 | 1,072.496 | 0.000 |
| 9 | 4.050 | 1,153.431 | 18.630 | 64.600 | 1,070.201 | 0.000 |
| 10 | 4.200 | 1,155.331 | 19.320 | 64.664 | 1,071.347 | 0.000 |

Book goodwill is retained in this normalized balance-sheet schedule. An accounting impairment is likely under O4 but would be noncash and does not establish realizable value; the DCF assigns no separate value to goodwill.

### Terminal value and result

P10 margin is `5.3810%`. With no enduring moat, `R = r`; `g/R = 21.5983%`. P11 revenue is `$85.680m`, NOPAT `$3.504m`, net investment `$0.757m`, borrowing `$0.042m`, and owner cash flow `−$0.685m`. The resulting terminal value is negative because financing cost still exceeds the small pivot’s net income.

| Component | Value |
|---|---:|
| PV of P1–P10 owner cash flow | -$1,231.345m |
| Terminal value at P10 | -$9.439m |
| PV of terminal value | -$3.893m |
| Operating equity value | -$1,235.239m |
| Excess assets | $1,756.969m |
| Unfloored equity value | $521.730m |
| Unfloored/floored value per share | **$1.92 / $1.92** |

O4’s value comes from preserving part of the current cash balance through an orderly retrenchment, not from a valuable terminal franchise.

## O5 — Capital Failure

This outcome is valued as recovery rather than a going concern. Probability remains `0.05`.

The middle case assumes failure in P4 after accessible cash has been consumed. Recovery assets are `$55m [J]`: `$15m` receivables/inventory/current assets, `$30m` from specialized PP&E at roughly 20% of carrying value, and `$10m` deposits or other assets. Goodwill, licensed technology, internally developed know-how and other intangibles receive zero recovery because no binding bidder evidence exists.

Claims and wind-down costs are `$405.926m [J/D]`: `$60m` trade and accrued claims, `$63.926m` financing claims, `$32m` lease/facility claims, and `$250m` severance, contract completion, professional and wind-down costs.

| Recovery calculation | Value |
|---|---:|
| Recovery assets | $55.000m |
| Claims and wind-down costs | -$405.926m |
| Undiscounted unfloored recovery | -$350.926m |
| P4 discount factor | 0.701706 |
| PV unfloored recovery | -$246.247m |
| Unfloored value per share | -$0.91 |
| Limited-liability common recovery | **$0.00** |

## Material assumptions

| Assumption | Value and covered outcomes | Evidence and classification |
|---|---|---|
| Period-one construction | Remaining FY2026 uses 35/92 of Q4; FY2027 uses 330/365. Q4 revenue is `$10.215m [D]`, the midpoint of `$31–34m` FY2026 guidance less `$22.285m` nine-month revenue. Q4 mix of `$9.000m` service and `$1.215m` hardware is `[J]`. Full FY2027 service/hardware assumptions are O1 `$55m/$16m`, O2 `$48m/$17m`, O3 `$50m/$8m`, and O4 `$40m/$4m [J]`. | Q3 revenue was `$9.050m`; adjusted gross margin was `74.6%`; management guided FY2026 revenue to `$31–34m`. [S3][S5] O3 and O4 deliberately depart below management’s growth expectations because those outcome causes assume delayed utility or QCCD-specific failure. |
| Revenue drivers | O1 service rises to `$2.020bn`, with `$240m` hardware in P10. O2 reaches `$545m` each of service and hardware. O3 ends at `$156m/$47m`. O4 hardware reaches zero in P5 and service recovers to `$84m`. | `$149.4m` of RPO, including `46.9%` expected within twelve months, supports near-term contracted activity but not the forecast scale. Sol is planned for 2H27 and Apollo for 2029; neither is integrated today. Oracle, RIKEN and multi-generation contracts establish demand but not production economics. [S3][S5][S7][S9][S10] Forecast paths are `[J]`. |
| Gross margins | Service margins progress from `70–76%` toward `72–82%`; hardware margins range from `10–20%` initially to `25–45%` where hardware survives. | Q3 adjusted gross margin was `74.6%`, but management excludes cost-of-revenue SBC and D&A, which the model separately expenses. Quantinuum discloses no unit ASP, hardware bill of materials, installation cost or segment contribution margin, making the stream split `[J]`. [S5] |
| R&D and overhead | P1 recurring cost assumptions are anchored to Q3 expenses after removing Q3 SBC from the functional lines. O1 retains the largest R&D and selling platform; O2 retains hardware engineering; O3 and O4 require progressively deeper retrenchment. | Q3 R&D was `$97.482m`, S&M `$14.856m`, and G&A `$22.149m`; Q3 SBC within these functions was approximately `$27.0m`, `$4.0m`, and `$5.5m`. Management expects continued losses and higher expense. [S3] Cost trajectories are `[J]`. |
| SBC | P1 SBC is `$110m/$105m/$100m/$95m` in O1–O4 and declines to `$90m/$50m/$12m/$8m` by P10. It is expensed and not added back. | Q3 SBC was approximately `$37.2m`; the filing reports `$205.9m` of recognized-plan compensation remaining over roughly 1.5–2.4 years, plus unmeasured performance awards. [S3] Future grants are uncertain, so paths are `[J]`. |
| Capex and D&A | P10 capex/D&A are O1 `$330m/$180m`, O2 `$130m/$100m`, O3 `$24m/$20m`, and O4 `$10m/$10m`. D&A is allocated 60% to PP&E and 40% to intangibles for the balance-sheet roll. | TTM capex was `$68.761m` and D&A `$35.201m`; the company says systems, materials and leasehold improvements are primary capital uses. [S3][S6] Allocation and forecast paths are `[J]`. |
| Other reinvestment | Includes bought technology, software and application IP: P1 `$20m/$15m/$10m/$8m` for O1–O4, declining or stabilizing with each outcome. | Quantinuum recorded a `$69.952m` licensed-technology investment in 2025, mostly noncash, but no recurring acquisition run rate exists. [S6] Forecast amounts are `[J]`. |
| Working capital | Target NWC is 10% of revenue in mature O1, 12% in O2, 8% in O3 and 5% in O4. Opening NWC is `−$14.058m [D]`. | TTM working-capital investment was `$28.378m`; 2026 included vendor down payments and strategic-supplier prepayments. [S3] Target ratios are `[J]`. |
| Borrowing | Each period borrows `L × net investment`; existing financing is refinanced. Interest is `7.07%` of opening financing debt. | The perpetual-license contract implies approximately 7.07%; Quantinuum otherwise had no funded debt. [S3][S6] Lender willingness beyond the asset-backed license is unproven, so borrowing is limited to the latest 5.5702% capital share. |
| Taxes and NOLs | Explicit-period cash tax is zero because accumulated modeled losses and a starting `$54.546m` tax-benefit pool offset positive income. Terminal tax is 24%. | The prospectus disclosed `$54.546m` of gross deferred tax assets primarily tied to UK NOLs and a full valuation allowance. The 10-Q says the effective rate differs from the 21% federal rate because of non-controlling interests and full U.S./UK valuation allowances. The prospectus used 24% as its combined corporate-rate assumption. [S3][S6] Applying the pool across the consolidated forecast is `[J]`; jurisdiction limits could reduce its value. |
| Tax Receivable Agreement | No TRA liability or payment is modeled. | QNT retains 15% and pays former owners 85% of specified realized tax savings, but no liability was recognized because realization was not considered more likely than not. Future exchanges and taxable income determine the amount. [S3][S6] Exclusion may overstate value if substantial TRA payments arise. |
| Terminal growth | O1 `3.50%`, O2 `3.00%`, O3 `2.50%`, O4 `2.00% [J]`. | These are long-run nominal-growth judgments, not analyst forecasts. P10 growth is within two percentage points of `g` in every outcome. |
| Return on new capital | O1 `15.00%`; O2–O4 `9.2600%`. | O1 alone has the outcome-dependent platform/customer-captivity moat. The 15% rate is below the 29.32% January 2026 U.S. system/application-software ROC benchmark. Without a structural moat, `R = r` by instruction. [S12] |
| Ratio sensitivity | P7 is the last pre-fade year. The alternative holds operating margin, capex/revenue, D&A/revenue and NWC/revenue at P7 levels through P10 and the terminal calculation. | `[J/D]`; P7 is chosen because P8–P10 contain the explicit transition toward sustainable economics. |
| O5 recovery | Failure in P4, `$55m` recovery assets, `$405.926m` claims and wind-down costs. | No disclosed liquidation appraisal exists. All recovery percentages and wind-down costs are `[J]`; specialized assets and cash consumption make common recovery highly uncertain. |

## Limitations and disagreements in the evidence

- Quantinuum reports one operating segment. Service and hardware are economic revenue streams constructed from product disclosures, not audited reportable segments.
- Neither customer pricing, workload utilization, renewals, churn, system manufacturing yield, installation cost nor customer contribution margin is disclosed. Those omissions dominate forecast uncertainty.
- RPO supports contracted activity but includes different obligation types and management-estimated timing; it does not establish recurring platform economics. [S3]
- O1’s margin requires both high service mix and genuine customer captivity. Current Nexus organization and job counts do not demonstrate paid retention or switching costs.
- O2’s technical success does not automatically create equity value because a hardware-heavy supplier can require large continuing reinvestment.
- The O3 zero floor conflicts superficially with its going-concern description but not its cause: operations can continue under external financing even when current shareholders’ modeled economic value is exhausted.
- O4’s lower-discount-rate sensitivity is slightly below its higher-rate value because its late owner cash flows and terminal value remain negative; a lower rate gives those negative amounts more weight.
- Cash after September 30 is estimated rather than reported. The estimate excludes post-quarter interest income, possible CHIPS draws, and undisclosed payments.
- The balance-sheet schedule retains book goodwill and normalizes noncash impairments. No goodwill or intangible carrying amount is added to DCF value.
- Performance-based equity awards without an accounting grant date are absent from the diluted count, while current options are conservatively included without treasury-stock offsets.
- The consolidated NOL treatment may be optimistic because tax losses reside in different jurisdictions. Conversely, no value is assigned to the IPO-related basis DTA because associated TRA obligations and realization are uncertain.

## Source notes

- **S1 — U.S. Department of the Treasury, [Daily Treasury Par Yield Curve Rates](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value_month=202611&type=daily_treasury_yield_curve).** November 25, 2026 row, 10-year column, and “Treasury Par Yield Curve Methodology.” Retrieved November 26, 2026.
- **S2 — Aswath Damodaran, NYU Stern, [Damodaran On-line Home Page](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm).** “Implied ERP on November 1, 2026,” trailing-12-month adjusted-payout series. Retrieved November 26, 2026.
- **S3 — SEC, Quantinuum Inc., [Form 10-Q for the quarter ended September 30, 2026](https://www.sec.gov/Archives/edgar/data/2110105/000162828026072454/qnt-20260930.htm), filed November 10, 2026.** Balance sheet pp. 3–4; cash flows p. 6; revenue/RPO Note 13 pp. 24–25; EPS and stock compensation Notes 15–16 pp. 26–30; income taxes pp. 22–23; MD&A pp. 34–47, especially operating expenses and liquidity/capital resources pp. 39–44; cover-page share count. Retrieved November 26, 2026.
- **S4 — SEC, Quantinuum Inc., [Form 10-Q for the quarter ended June 30, 2026](https://www.sec.gov/Archives/edgar/data/2110105/000162828026056743/qnt-20260630.htm), filed August 2026.** Six-month statement of cash flows, p. 6, used with S3 to derive Q3 operating cash use and capex. Retrieved November 26, 2026.
- **S5 — SEC, Quantinuum Inc., [Form 8-K Exhibit 99.1, “Quantinuum Reports Third Quarter 2026 Results and Raises Full-Year Revenue Outlook”](https://www.sec.gov/Archives/edgar/data/2110105/000162828026071000/q32026earningspressrelease.htm), filed November 5, 2026.** Third-quarter financial highlights; product roadmap; commercial highlights; financial outlook; GAAP-to-adjusted gross-margin reconciliation. Retrieved November 26, 2026.
- **S6 — SEC, Quantinuum Inc., [Final IPO Prospectus, Form 424B4](https://www.sec.gov/Archives/edgar/data/2110105/000162828026041003/quantinuum-424b4.htm), filed June 5, 2026.** Historical statements and cash flows; Note 5, goodwill/intangibles and perpetual-license obligation; Note 15, income taxes and NOL deferred tax assets; Up-C/TRA pro-forma notes; business and risk factors. Retrieved November 26, 2026.
- **S7 — Quantinuum Investor Relations/FactSet, [Q3 2026 earnings-call corrected transcript](https://ir.quantinuum.com/static-files/a15ce86a-3077-4bc1-acf4-604b5d2aad88), November 5, 2026.** Prepared remarks pp. 6–12; hyperscaler economics, backlog and Nexus conversion pp. 17–19. Management forecasts and characterizations are judgments. Retrieved November 26, 2026.
- **S8 — American Physical Society, Perlin et al., [“Fault-Tolerant Execution of Error-Corrected Quantum Algorithms,” Physical Review X 16, 041048](https://journals.aps.org/prx/pdf/10.1103/gnq3-c2df), November 19, 2026.** Abstract, introduction, experimental results and conclusion. Retrieved November 26, 2026.
- **S9 — Oracle, [“Quantinuum and Oracle Partner to Accelerate Hybrid Quantum Compute Adoption on Oracle Cloud Infrastructure”](https://www.oracle.com/news/announcement/quantinuum-and-oracle-partner-to-accelerate-hybrid-quantum-compute-adoption-on-oracle-cloud-infrastructure-2026-08-11/), August 11, 2026.** Planned system deployment, service integration and future-product disclaimer. Retrieved November 26, 2026.
- **S10 — RIKEN, [“Expanding partnership with Quantinuum to accelerate quantum-AI hybrid supercomputing”](https://www.riken.jp/en/news_pubs/news/2026/20261110_1/index.html), November 10, 2026.** Reimei upgrade and hybrid-computing collaboration. Retrieved November 26, 2026.
- **S11 — DARPA, [Quantum Benchmarking Initiative Stage B selection](https://www.darpa.mil/research/programs/quantum-benchmarking-initiative/stage-b-selection) and [October 2026 Stage C announcement](https://www.darpa.mil/news/2026/four-more-teams-enter-quantum-benchmarking-initiative-final-stage).** Selection lists and descriptions of validation stages. Retrieved November 26, 2026.
- **S12 — Aswath Damodaran, NYU Stern, [Economic Value Added by Sector (US)](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/datafile/EVA.html).** January 2026 data; “Software (System & Application)” row, ROC column. Retrieved November 26, 2026.

## Persistence

| ID | Period-10 operating margin | What the margin rests on | Moat beyond period 10 | Return on new capital R | Benchmark or peer for R |
|---|---:|---|---|---:|---|
| O1 | 32.0531% | 82% service gross margin, 45% hardware gross margin, R&D at 17.7% of revenue, S&M 10.2%, G&A 6.2%, SBC 4.0%, and D&A 8.0%. Requires recurring Nexus/compute revenue and cross-generation retention. | Customer captivity and full-stack strategic position; structural only in this outcome and ends if workloads become inexpensive to port. | 15.0000% | Damodaran January 2026 U.S. system/application-software ROC of 29.32%; model uses a materially lower rate. |
| O2 | 8.2110% | 50/50 service/hardware mix, 55.0% blended gross margin, continuing manufacturing and support expense, and R&D at 18.3% of revenue. | None; know-how advantage fades and cloud/customer portability prevents captivity. | 9.2600% | None; set equal to `r`. |
| O3 | 4.9606% | Deep reduction to `$45m` R&D, `$15m` S&M, `$22m` G&A and `$12m` SBC against a `$203m` specialist research franchise. | None; reputation and research relationships do not protect pricing. | 9.2600% | None; set equal to `r`. |
| O4 | 5.3810% | Hardware exit, 78% gross margin on `$84m` software/licensing/services revenue, and a small `$61m` total operating-cost base including D&A. | None; the QCCD moat candidate has failed. | 9.2600% | None; set equal to `r`. |

## Sensitivities

Per-share values are floored at zero. “Ratios held” freezes P7 operating margin, capex/revenue, D&A/revenue and NWC/revenue through P10 and terminal value.

| ID | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at the pre-fade year |
|---|---:|---:|---:|---:|
| O1 | $10.46 | $4.70 | $6.76 | $0.00 |
| O2 | $0.00 | $0.00 | $0.00 | $0.00 |
| O3 | $0.00 | $0.00 | $0.00 | $0.00 |
| O4 | $1.81 | $2.03 | $1.92 | $0.60 |
| O5 | $0.00 | $0.00 | $0.00 | Not applicable |

## Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | Platform Standard | 0.20 | $6.99 |
| O2 | Compute Leader | 0.25 | $0.00 |
| O3 | Research Franchise | 0.30 | $0.00 |
| O4 | Modality Eclipse | 0.20 | $1.92 |
| O5 | Capital Failure | 0.05 | $0.00 |
| **Probability-weighted finding** |  | **1.00** | **$1.78** |