# Broadcom Inc. (AVGO) — Model stage

**Valuation date:** 2026-10-29  
**Security:** Broadcom Inc. common stock, $0.001 par value, Nasdaq Global Select Market  
**Units:** USD billions except per-share values and ratios  
**Discount rate:** 9.18%  
**Diluted shares:** 4.894629865 billion, held constant  
**Excess cash:** $15.975 billion, added once

The six retained outcomes produce a **$199.54 probability-weighted scenario value per share**. Probabilities remain unchanged because no new primary evidence contradicts the Weigh-stage distribution.

The reproducible decimal-arithmetic model is in [model.ps1](C:/Users/Dylan/AppData/Local/Temp/claude/C--Users-Dylan-projects-agent-targets/88a136bc-2e9e-444b-bb74-7be4b69f0a1c/scratchpad/head/runs/AVGO-20261029T231355Z-b284/model.ps1).

## Method and evidence

P1 ends 2027-10-29; P2–P10 end each following October 29 through 2036. Because the valuation date is three days before Broadcom’s guided FY2026 year-end, P1 comprises a three-day Q4 stub plus almost all FY2027:

`$34.8 × 3 / 91 = $1.147253B` guided revenue stub.

The latest balance sheet is dated 2026-08-02. Unfiled net cash generated or spent through the valuation date is not separately credited. This is a limitation; any difference moves equity value dollar-for-dollar.

This is an equity cash-flow DCF:

`owner cash = net income attributable to common + D&A − capex − Δworking capital − other identified reinvestment`

SBC remains an expense and is not added back. Normalized annual cash interest is:

`$61.079B debt × 4.00% = $2.443160B`

Debt is held constant under sustainable refinancing and is not subtracted again because net income is already after interest. Excess-cash income is excluded. Positive owner cash is distributed; shortfalls are owner-funded at 9.18% without changing shares.

Primary evidence:

1. **SEC, Broadcom Form 10-Q for 2026-08-02, accession 0001730168-26-000080**, cover; balance sheet p.2; operations p.3; cash flows p.5; Notes 2, 4–10 pp.9–21; MD&A pp.27–31; [filing](https://www.sec.gov/Archives/edgar/data/1730168/000173016826000080/avgo-20260802.htm), retrieved 2026-10-29 18:33 CDT.
2. **Broadcom, Q3 FY2026 results, 2026-09-02**, highlights, financial tables and Business Outlook; [release](https://investors.broadcom.com/news-releases/news-release-details/broadcom-inc-announces-third-quarter-fiscal-year-2026-financial), retrieved 2026-10-29 18:33 CDT.
3. **Broadcom Q3 FY2026 earnings call**, CEO/CFO prepared remarks and Q&A; [transcript](https://www.fool.com/earnings/call-transcripts/2026/09/09/broadcom-avgo-q3-2026-earnings-call-transcript/), retrieved 2026-10-29 18:33 CDT.
4. **Broadcom, $63 billion AI financing announcement, 2026-10-26**, [announcement](https://investors.broadcom.com/news-releases/news-release-details/bank-america-blackstone-citi-and-morgan-stanley-announce) and [infographic pp.1–2](https://investors.broadcom.com/static-files/f4bda79d-cc66-4748-919b-40d08c658f2d), retrieved 2026-10-29 18:33 CDT.
5. **Broadcom, Q3 2026 Company Overview**, pp.16 and 22; [presentation](https://investors.broadcom.com/static-files/602c2fd3-89a0-436f-b638-4890f20feda7), retrieved 2026-10-29 18:33 CDT.

## P1 comparators

Q3 annualized figures:

- Revenue: `$29.591 × 4 = $118.364B`
- GAAP operating margin: `$15.955 / $29.591 = 53.9184%`
- Capex: `($14.197 CFO − $13.665 FCF) × 4 = $2.128B`
- D&A: `($2.042 + $0.171) × 4 = $8.852B`
- GAAP tax rate: `$2.187 / $15.275 = 14.3175%`

Q4 revenue guidance annualizes to `$34.8 × 4 = $139.2B`. Management’s Q4 operating-margin guidance is 66% non-GAAP and is not directly comparable with modeled GAAP margins.

Every P1 capex figure exceeds the Q3 run rate by more than 10%. O1/O2 fund the $115B AI target, O3 funds contracted deliveries, and O4–O6 still incur committed inventory, rack-support and capacity costs before deployment breaks or restructuring.

### O1 P1 — Platform Leader

| Line | Outcome | Guidance | Q3 annualized | Target/contract evidence |
|---|---:|---:|---:|---|
| Revenue | 168.400 | 139.200 annualized | 118.364 | $115B FY2027 AI target; $179.2B RPO |
| GAAP operating margin | 52.0% | 66% non-GAAP | 53.918% | No GAAP target |
| Capex | 8.420 | 1.4 Q4 | 2.128 | Capacity/support judgment |
| D&A | 8.664 | Not given | 8.852 | $6.980B FY2027 scheduled amortization plus depreciation |
| Tax | 13.620; 16.0% | 16% | 14.318% | Normalized guidance rate |

P1 is $1.147B guided stub plus $167.253B outcome remainder. The revenue uplift reflects the $115B AI target plus $17.4B non-AI and $36B software.

### O2 P1 — Silicon Leader

| Line | Outcome | Guidance | Q3 annualized | Target/contract evidence |
|---|---:|---:|---:|---|
| Revenue | 167.400 | 139.200 | 118.364 | $115B AI; initial software erosion |
| GAAP operating margin | 51.0% | 66% non-GAAP | 53.918% | No GAAP target |
| Capex | 8.370 | 1.4 Q4 | 2.128 | AI-capacity judgment |
| D&A | 8.654 | Not given | 8.852 | Filing amortization schedule |
| Tax | 13.269; 16.0% | 16% | 14.318% | Normalized guidance rate |

P1 is $1.147B stub plus $166.253B remainder. The AI mechanism matches O1, while software starts $1B lower.

### O3 P1 — Contract Harvest

| Line | Outcome | Guidance | Q3 annualized | Target/contract evidence |
|---|---:|---:|---:|---|
| Revenue | 152.900 | 139.200 | 118.364 | $100B AI versus $115B target |
| GAAP operating margin | 52.0% | 66% non-GAAP | 53.918% | No GAAP target |
| Capex | 7.645 | 1.4 Q4 | 2.128 | Contracted deliveries |
| D&A | 8.509 | Not given | 8.852 | Filing amortization schedule |
| Tax | 12.330; 16.0% | 16% | 14.318% | Normalized guidance rate |

The outcome is above the run rate because contracted deliveries continue, but AI is 13% below management’s FY2027 target.

### O4 P1 — Funding Break

| Line | Outcome | Guidance | Q3 annualized | Target/contract evidence |
|---|---:|---:|---:|---|
| Revenue | 131.700 | 139.200 | 118.364 | $80B AI; break in P3 |
| GAAP operating margin | 45.0% | 66% non-GAAP | 53.918% | Financing friction |
| Capex | 5.268 | 1.4 Q4 | 2.128 | Commitments precede break |
| D&A | 8.297 | Not given | 8.852 | Filing amortization schedule |
| Tax | 9.091; 16.0% | 16% | 14.318% | Normalized guidance rate |

Financing friction slows deployment immediately, but the modeled $20B RVS/funding loss occurs in P3.

### O5 P1 — Dual Erosion

| Line | Outcome | Guidance | Q3 annualized | Target/contract evidence |
|---|---:|---:|---:|---|
| Revenue | 120.000 | 139.200 | 118.364 | $70B AI; $33B software |
| GAAP operating margin | 38.0% | 66% non-GAAP | 53.918% | Both franchises erode |
| Capex | 4.200 | 1.4 Q4 | 2.128 | Commitments despite contraction |
| D&A | 8.180 | Not given | 8.852 | Filing amortization schedule |
| Tax | 6.905; 16.0% | 16% | 14.318% | Normalized guidance rate |

Revenue is 13.8% below annualized guidance but only 1.4% above the Q3 run rate.

### O6 P1 — Restructuring Event

| Line | Outcome | Guidance | Q3 annualized | Target/contract evidence |
|---|---:|---:|---:|---|
| Revenue | 110.000 | 139.200 | 118.364 | $60B AI; customer stress |
| GAAP operating margin | 25.0% | 66% non-GAAP | 53.918% | Stress precedes P2 event |
| Capex | 3.300 | 1.4 Q4 | 2.128 | Pre-event commitments |
| D&A | 8.080 | Not given | 8.852 | Filing amortization schedule |
| Tax | 4.009; 16.0% | 16% | 14.318% | Normalized guidance rate |

The large guidance and margin shortfalls are outcome conditions, not probability changes.

## Assumption register

| Definition | Value | Outcomes | Evidence and uncertainty |
|---|---|---|---|
| Discount rate | 9.18% | All | Research-stage Treasury plus implied ERP |
| Diluted shares | 4.894629865B | All | Held constant; no buyback accretion |
| Excess cash | $15.975B | All | $23.975B cash less $8B operating minimum |
| Gross margins | AI 45–66%; non-AI 55–65%; software 75–90% | Each | Q3 consolidated gross margin 69%; segment splits are judgments |
| GAAP operating margins | O1 52→43%; O2 51→35%; O3 52→35%; O4 45→34% with 8% break; O5 38→23%; O6 25→−10% | Each | Q3 GAAP 53.9%; FY2021–FY2025 were 31.0%, 42.8%, 45.2%, 26.1%, 39.9% |
| SBC/revenue | O1/O2 5→2%; O3 5.5→2.2%; O4 6→2.5%; O5 6.5→2.8%; O6 7% pre-event | Each | Q3 SBC $2.019B; $18.221B unrecognized over 2.9 years |
| Tax | 16% fading to 21% | O1–O5 | Management’s 16% guidance; normalized terminal judgment |
| Interest | $2.443160B annually | Pre-event | $61.079B × 4% weighted coupon |
| Acquisition amortization | 6.980, 5.833, 4.686, 3.479, 0.800, 0.700, 0.600, 0.500, 0.400, 0.339 | Pre-event | Filing schedule; “thereafter” allocation is a judgment |
| Capex/revenue | O1/O2 5→3.5%; O3 5→3%; O4 4→3%; O5 3.5→3%; O6 3→1% | Each | Above historical 0.98–1.61% because of AI commitments/support |
| NWC/revenue | O1/O2 14→17%; O3 14→16%; O4 15→16% with 18% break build; O5 15–16%; O6 16→20% | Each | Starting operating NWC $9.612B; future ratios are judgments |
| Other loss/reinvestment | O4 $20B P3; O6 $43B P2 | O4/O6 | Within disclosed RVS exposure; older $29B and newer $43B are not added |
| Starting balance sheet | Cash 8; NWC 9.612; PP&E 3.144; intangibles 24.317; goodwill 97.801; debt 61.079 | All | Filing plus Research-stage operating-cash judgment |
| Terminal growth | O1 2.5%; O2/O3/O4 2%; O5 1.5% | Each | P10 growth is within about two points of `g` |
| Terminal moat support | Silicon process/learning curve, protected IP, and surviving software switching/ecosystem control | O1–O5 | Fixed contracts and financing arrangements do not support terminal excess returns |

Partition notation: `R` is restructuring; `F` is a material funding/infrastructure break; `Prod` is production XPU customers; `Succ` is successor commitments beyond P5. `AI=1` requires at least four P3 production customers and three P5 successor commitments. `SW=1` first becomes testable at P4 after two consecutive periods below P1 software revenue. Tests are applied in order R, F, AI, SW; the residual is O3.

## O1 — Platform Leader

### Income schedule

| P | End | AI | Non-AI | Software | Revenue | Gross profit | OpEx | Op income | Pretax | Tax | Net income | SBC |
|---:|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2027-10-29 | 115.0 | 17.4 | 36.0 | 168.4 | 119.610 | 32.042 | 87.568 | 85.125 | 13.620 | 71.505 | 8.420 |
| 2 | 2028-10-29 | 230.0 | 18.0 | 38.2 | 286.2 | 196.730 | 50.768 | 145.962 | 143.519 | 24.398 | 119.121 | 11.448 |
| 3 | 2029-10-29 | 285.0 | 18.7 | 40.7 | 344.4 | 234.035 | 61.835 | 172.200 | 169.757 | 30.556 | 139.201 | 11.021 |
| 4 | 2030-10-29 | 320.0 | 19.4 | 43.1 | 382.5 | 256.200 | 68.775 | 187.425 | 184.982 | 35.147 | 149.835 | 10.710 |
| 5 | 2031-10-29 | 342.0 | 20.2 | 45.5 | 407.7 | 269.540 | 73.844 | 195.696 | 193.253 | 38.651 | 154.602 | 10.193 |
| 6 | 2032-10-29 | 359.0 | 21.0 | 47.8 | 427.8 | 279.250 | 78.184 | 201.066 | 198.623 | 40.718 | 157.905 | 9.839 |
| 7 | 2033-10-29 | 373.0 | 21.8 | 50.0 | 444.8 | 288.565 | 83.957 | 204.608 | 202.165 | 42.455 | 159.710 | 9.786 |
| 8 | 2034-10-29 | 386.0 | 22.5 | 52.1 | 460.6 | 296.975 | 89.705 | 207.270 | 204.827 | 43.014 | 161.813 | 9.673 |
| 9 | 2035-10-29 | 398.0 | 23.2 | 54.1 | 475.3 | 304.560 | 95.428 | 209.132 | 206.689 | 43.405 | 163.284 | 9.506 |
| 10 | 2036-10-29 | 408.0 | 23.8 | 56.0 | 487.8 | 310.670 | 100.916 | 209.754 | 207.311 | 43.535 | 163.776 | 9.756 |

### Owner cash

| P | Net income | D&A | Capex | ΔWC | Owner cash | Margin | PV |
|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 71.505 | 8.664 | 8.420 | 13.964 | 57.785 | 34.3% | 52.926 |
| 2 | 119.121 | 9.267 | 14.310 | 19.354 | 94.724 | 33.1% | 79.465 |
| 3 | 139.201 | 9.852 | 18.942 | 12.174 | 117.937 | 34.2% | 90.619 |
| 4 | 149.835 | 10.364 | 19.890 | 9.921 | 130.388 | 34.1% | 91.763 |
| 5 | 154.602 | 8.954 | 19.570 | 4.284 | 139.703 | 34.3% | 90.051 |
| 6 | 157.905 | 10.112 | 19.251 | 3.417 | 145.349 | 34.0% | 85.813 |
| 7 | 159.710 | 10.830 | 18.682 | 2.890 | 148.969 | 33.5% | 80.555 |
| 8 | 161.813 | 11.554 | 17.963 | 2.686 | 152.718 | 33.2% | 75.639 |
| 9 | 163.284 | 12.283 | 17.586 | 2.499 | 155.482 | 32.7% | 70.533 |
| 10 | 163.776 | 12.534 | 17.073 | 2.125 | 157.112 | 32.2% | 65.280 |

### Operating balance sheet

| P | NWC | Net PP&E | Intangibles | IC ex-goodwill | Debt | Cumulative owner flow |
|---:|---:|---:|---:|---:|---:|---:|
| 1 | 23.576 | 9.880 | 17.337 | 58.793 | 61.079 | 57.785 |
| 2 | 42.930 | 20.756 | 11.504 | 83.190 | 61.079 | 152.509 |
| 3 | 55.104 | 34.532 | 6.818 | 104.454 | 61.079 | 270.446 |
| 4 | 65.025 | 47.537 | 3.339 | 123.901 | 61.079 | 400.834 |
| 5 | 69.309 | 58.952 | 2.539 | 138.800 | 61.079 | 540.536 |
| 6 | 72.726 | 68.792 | 1.839 | 151.357 | 61.079 | 685.885 |
| 7 | 75.616 | 77.243 | 1.239 | 162.098 | 61.079 | 834.854 |
| 8 | 78.302 | 84.152 | 0.739 | 171.193 | 61.079 | 987.572 |
| 9 | 80.801 | 89.855 | 0.339 | 178.995 | 61.079 | 1,143.054 |
| 10 | 82.926 | 94.733 | 0 | 185.659 | 61.079 | 1,300.166 |

### Partition tests

| P | R | F | Prod | Succ | AI | Software | SW streak | SW |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 0 | 0 | 4 | 0 | 0 | 36.0 | 0 | 0 |
| 2 | 0 | 0 | 5 | 1 | 0 | 38.2 | 0 | 0 |
| 3 | 0 | 0 | 6 | 2 | 0 | 40.7 | 0 | 0 |
| 4 | 0 | 0 | 6 | 2 | 0 | 43.1 | 0 | 0 |
| 5 | 0 | 0 | 6 | 3 | 1 | 45.5 | 0 | 0 |
| 6 | 0 | 0 | 6 | 3 | 1 | 47.8 | 0 | 0 |
| 7 | 0 | 0 | 6 | 3 | 1 | 50.0 | 0 | 0 |
| 8 | 0 | 0 | 6 | 3 | 1 | 52.1 | 0 | 0 |
| 9 | 0 | 0 | 6 | 3 | 1 | 54.1 | 0 | 0 |
| 10 | 0 | 0 | 6 | 3 | 1 | 56.0 | 0 | 0 |

Terminal revenue is $499.995B, operating margin 43%, D&A $12.500B, capex $17.500B, NWC $84.999B and owner cash $160.845B. Reinvestment rate is 4.2%; `g / reinvestment rate` and forward `ΔNOPAT / ΔIC` both equal **60.0%**. Structural process/learning-curve, protected-IP and software-switching moats support the excess return.

| PV P1–P10 | Terminal value | PV terminal | Excess cash | Equity | Per share |
|---:|---:|---:|---:|---:|---:|
| 782.643 | 2,407.861 | 1,000.462 | 15.975 | 1,799.080 | **$367.56** |

Rate sensitivity: **$435.01 / $367.56 / $317.74** at 8.18% / 9.18% / 10.18%. P5-ratio sensitivity: **$384.24**.

## O2 — Silicon Leader

### Income schedule

| P | End | AI | Non-AI | Software | Revenue | Gross profit | OpEx | Op income | Pretax | Tax | Net income | SBC |
|---:|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2027-10-29 | 115.0 | 17.4 | 35.0 | 167.4 | 118.710 | 33.336 | 85.374 | 82.931 | 13.269 | 69.662 | 8.370 |
| 2 | 2028-10-29 | 230.0 | 18.0 | 32.2 | 280.2 | 191.008 | 56.512 | 134.496 | 132.053 | 22.449 | 109.604 | 11.768 |
| 3 | 2029-10-29 | 285.0 | 18.7 | 28.3 | 332.0 | 222.309 | 72.909 | 149.400 | 146.957 | 26.452 | 120.505 | 11.620 |
| 4 | 2030-10-29 | 320.0 | 19.4 | 24.9 | 364.3 | 239.073 | 86.067 | 153.006 | 150.563 | 28.607 | 121.956 | 10.929 |
| 5 | 2031-10-29 | 342.0 | 20.2 | 22.4 | 384.6 | 247.854 | 94.014 | 153.840 | 151.397 | 30.279 | 121.117 | 10.384 |
| 6 | 2032-10-29 | 359.0 | 21.0 | 21.3 | 401.3 | 254.335 | 97.828 | 156.507 | 154.064 | 31.583 | 122.481 | 10.033 |
| 7 | 2033-10-29 | 373.0 | 21.8 | 21.1 | 415.9 | 261.289 | 103.247 | 158.042 | 155.599 | 32.676 | 122.923 | 9.566 |
| 8 | 2034-10-29 | 386.0 | 22.5 | 21.4 | 429.9 | 267.847 | 108.784 | 159.063 | 156.620 | 32.890 | 123.730 | 9.458 |
| 9 | 2035-10-29 | 398.0 | 23.2 | 21.8 | 443.0 | 273.746 | 114.266 | 159.480 | 157.037 | 32.978 | 124.059 | 9.303 |
| 10 | 2036-10-29 | 408.0 | 23.8 | 22.3 | 454.1 | 278.556 | 119.621 | 158.935 | 156.492 | 32.863 | 123.629 | 9.082 |

### Owner cash

| P | Net income | D&A | Capex | ΔWC | Owner cash | Margin | PV |
|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 69.662 | 8.654 | 8.370 | 13.824 | 56.122 | 33.5% | 51.403 |
| 2 | 109.604 | 9.195 | 14.010 | 18.594 | 86.195 | 30.8% | 72.310 |
| 3 | 120.505 | 9.666 | 18.260 | 11.090 | 100.821 | 30.4% | 77.468 |
| 4 | 121.956 | 10.036 | 18.944 | 8.811 | 104.238 | 28.6% | 73.359 |
| 5 | 121.117 | 8.492 | 18.461 | 3.451 | 107.698 | 28.0% | 69.421 |
| 6 | 122.481 | 9.529 | 18.059 | 2.839 | 111.112 | 27.7% | 65.600 |
| 7 | 122.923 | 10.166 | 17.468 | 2.482 | 113.139 | 27.2% | 61.180 |
| 8 | 123.730 | 10.818 | 16.766 | 2.380 | 115.401 | 26.8% | 57.156 |
| 9 | 124.059 | 11.475 | 16.391 | 2.227 | 116.916 | 26.4% | 53.038 |
| 10 | 123.629 | 11.692 | 15.894 | 1.887 | 117.540 | 25.9% | 48.837 |

### Operating balance sheet

| P | NWC | Net PP&E | Intangibles | IC ex-goodwill | Debt | Cumulative owner flow |
|---:|---:|---:|---:|---:|---:|---:|
| 1 | 23.436 | 9.840 | 17.337 | 58.613 | 61.079 | 56.122 |
| 2 | 42.030 | 20.488 | 11.504 | 82.022 | 61.079 | 142.317 |
| 3 | 53.120 | 33.768 | 6.818 | 101.706 | 61.079 | 243.138 |
| 4 | 61.931 | 46.154 | 3.339 | 119.424 | 61.079 | 347.375 |
| 5 | 65.382 | 56.923 | 2.539 | 132.844 | 61.079 | 455.073 |
| 6 | 68.221 | 66.153 | 1.839 | 144.213 | 61.079 | 566.185 |
| 7 | 70.703 | 74.055 | 1.239 | 153.997 | 61.079 | 679.324 |
| 8 | 73.083 | 80.503 | 0.739 | 162.325 | 61.079 | 794.725 |
| 9 | 75.310 | 85.819 | 0.339 | 169.468 | 61.079 | 911.641 |
| 10 | 77.197 | 90.360 | 0 | 175.557 | 61.079 | 1,029.181 |

### Partition tests

| P | R | F | Prod | Succ | AI | Software | SW streak | SW |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 0 | 0 | 4 | 0 | 0 | 35.0 | 0 | 0 |
| 2 | 0 | 0 | 5 | 1 | 0 | 32.2 | 1 | 0 |
| 3 | 0 | 0 | 6 | 2 | 0 | 28.3 | 2 | 0 |
| 4 | 0 | 0 | 6 | 2 | 0 | 24.9 | 3 | 1 |
| 5 | 0 | 0 | 6 | 3 | 1 | 22.4 | 4 | 1 |
| 6 | 0 | 0 | 6 | 3 | 1 | 21.3 | 5 | 1 |
| 7 | 0 | 0 | 6 | 3 | 1 | 21.1 | 6 | 1 |
| 8 | 0 | 0 | 6 | 3 | 1 | 21.4 | 7 | 1 |
| 9 | 0 | 0 | 6 | 3 | 1 | 21.8 | 8 | 1 |
| 10 | 0 | 0 | 6 | 3 | 1 | 22.3 | 9 | 1 |

Terminal revenue is $463.182B; owner cash is $119.964B. Reinvestment rate is 4.8% and terminal RONIC is **41.5%**, supported only by surviving structural silicon process/IP advantages.

| PV P1–P10 | Terminal value | PV terminal | Excess cash | Equity | Per share |
|---:|---:|---:|---:|---:|---:|
| 629.772 | 1,670.807 | 694.217 | 15.975 | 1,339.964 | **$273.76** |

Rate sensitivity: **$319.02 / $273.76 / $239.59**. P5-ratio sensitivity: **$287.70**.

## O3 — Contract Harvest

### Income schedule

| P | End | AI | Non-AI | Software | Revenue | Gross profit | OpEx | Op income | Pretax | Tax | Net income | SBC |
|---:|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2027-10-29 | 100.0 | 17.4 | 35.5 | 152.9 | 108.731 | 29.223 | 79.508 | 77.065 | 12.330 | 64.734 | 8.410 |
| 2 | 2028-10-29 | 175.0 | 18.0 | 37.0 | 230.0 | 158.200 | 40.900 | 117.300 | 114.857 | 19.526 | 95.331 | 10.350 |
| 3 | 2029-10-29 | 205.0 | 18.6 | 38.2 | 261.8 | 175.052 | 49.388 | 125.664 | 123.221 | 22.180 | 101.041 | 9.687 |
| 4 | 2030-10-29 | 180.0 | 19.2 | 39.3 | 238.5 | 157.065 | 52.125 | 104.940 | 102.497 | 19.474 | 83.022 | 7.871 |
| 5 | 2031-10-29 | 150.0 | 19.8 | 40.4 | 210.2 | 138.628 | 52.446 | 86.182 | 83.739 | 16.748 | 66.991 | 6.306 |
| 6 | 2032-10-29 | 125.0 | 20.4 | 41.5 | 186.9 | 123.741 | 50.850 | 72.891 | 70.448 | 14.442 | 56.006 | 5.233 |
| 7 | 2033-10-29 | 110.0 | 21.0 | 42.6 | 173.6 | 115.154 | 49.186 | 65.968 | 63.525 | 13.340 | 50.185 | 4.514 |
| 8 | 2034-10-29 | 105.0 | 21.6 | 43.7 | 170.3 | 113.617 | 50.606 | 63.011 | 60.568 | 12.719 | 47.849 | 4.087 |
| 9 | 2035-10-29 | 107.0 | 22.2 | 44.8 | 174.0 | 116.140 | 53.500 | 62.640 | 60.197 | 12.641 | 47.556 | 4.002 |
| 10 | 2036-10-29 | 110.0 | 22.8 | 45.9 | 178.7 | 119.243 | 56.698 | 62.545 | 60.102 | 12.621 | 47.480 | 3.931 |

### Owner cash

| P | Net income | D&A | Capex | ΔWC | Owner cash | Margin | PV |
|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 64.734 | 8.509 | 7.645 | 11.794 | 53.804 | 35.2% | 49.281 |
| 2 | 95.331 | 8.593 | 11.500 | 13.094 | 79.330 | 34.5% | 66.551 |
| 3 | 101.041 | 8.351 | 12.566 | 7.388 | 89.438 | 34.2% | 68.721 |
| 4 | 83.022 | 7.295 | 10.494 | -3.728 | 83.551 | 35.0% | 58.801 |
| 5 | 66.991 | 4.584 | 8.408 | -4.528 | 67.695 | 32.2% | 43.635 |
| 6 | 56.006 | 4.438 | 6.915 | -3.728 | 57.257 | 30.6% | 33.804 |
| 7 | 50.185 | 4.419 | 6.076 | -2.128 | 50.656 | 29.2% | 27.392 |
| 8 | 47.849 | 4.417 | 5.620 | -0.528 | 47.174 | 27.7% | 23.364 |
| 9 | 47.556 | 4.576 | 5.394 | 0.592 | 46.146 | 26.5% | 20.933 |
| 10 | 47.480 | 4.807 | 5.361 | 0.752 | 46.174 | 25.8% | 19.185 |

### Operating balance sheet

| P | NWC | Net PP&E | Intangibles | IC ex-goodwill | Debt | Cumulative owner flow |
|---:|---:|---:|---:|---:|---:|---:|
| 1 | 21.406 | 9.260 | 17.337 | 56.003 | 61.079 | 53.804 |
| 2 | 34.500 | 18.000 | 11.504 | 72.004 | 61.079 | 133.135 |
| 3 | 41.888 | 26.901 | 6.818 | 83.607 | 61.079 | 222.573 |
| 4 | 38.160 | 33.579 | 3.339 | 83.078 | 61.079 | 306.124 |
| 5 | 33.632 | 38.204 | 2.539 | 82.375 | 61.079 | 373.819 |
| 6 | 29.904 | 41.381 | 1.839 | 81.124 | 61.079 | 431.075 |
| 7 | 27.776 | 43.638 | 1.239 | 80.653 | 61.079 | 481.731 |
| 8 | 27.248 | 45.341 | 0.739 | 81.328 | 61.079 | 528.905 |
| 9 | 27.840 | 46.559 | 0.339 | 82.738 | 61.079 | 575.050 |
| 10 | 28.592 | 47.452 | 0 | 84.044 | 61.079 | 621.224 |

### Partition tests

| P | R | F | Prod | Succ | AI | Software | SW streak | SW |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 0 | 0 | 4 | 0 | 0 | 35.5 | 0 | 0 |
| 2 | 0 | 0 | 5 | 1 | 0 | 37.0 | 0 | 0 |
| 3 | 0 | 0 | 5 | 1 | 0 | 38.2 | 0 | 0 |
| 4 | 0 | 0 | 4 | 1 | 0 | 39.3 | 0 | 0 |
| 5 | 0 | 0 | 3 | 1 | 0 | 40.4 | 0 | 0 |
| 6 | 0 | 0 | 3 | 1 | 0 | 41.5 | 0 | 0 |
| 7 | 0 | 0 | 3 | 1 | 0 | 42.6 | 0 | 0 |
| 8 | 0 | 0 | 3 | 1 | 0 | 43.7 | 0 | 0 |
| 9 | 0 | 0 | 3 | 1 | 0 | 44.8 | 0 | 0 |
| 10 | 0 | 0 | 3 | 1 | 0 | 45.9 | 0 | 0 |

Terminal revenue is $182.274B and owner cash $46.985B. Reinvestment rate is 2.9%; accounting RONIC is **68.0%**. Finite contracts no longer support terminal value; surviving process/IP and software-switching moats do. Expensed R&D and outsourced fabrication materially inflate accounting RONIC.

| PV P1–P10 | Terminal value | PV terminal | Excess cash | Equity | Per share |
|---:|---:|---:|---:|---:|---:|
| 411.668 | 654.394 | 271.899 | 15.975 | 699.542 | **$142.92** |

Rate sensitivity: **$161.61 / $142.92 / $128.61**. P5-ratio sensitivity: **$150.33**.

## O4 — Funding Break

### Income schedule

| P | End | AI | Non-AI | Software | Revenue | Gross profit | OpEx | Op income | Pretax | Tax | Net income | SBC |
|---:|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2027-10-29 | 80.0 | 17.2 | 34.5 | 131.7 | 90.624 | 31.359 | 59.265 | 56.822 | 9.091 | 47.730 | 7.902 |
| 2 | 2028-10-29 | 90.0 | 17.5 | 35.0 | 142.5 | 95.650 | 38.650 | 57.000 | 54.557 | 9.275 | 45.282 | 7.125 |
| 3 | 2029-10-29 | 60.0 | 17.8 | 35.5 | 113.3 | 69.276 | 60.212 | 9.064 | 6.621 | 0 | 6.621 | 5.665 |
| 4 | 2030-10-29 | 55.0 | 18.2 | 36.0 | 109.2 | 71.564 | 44.264 | 27.300 | 24.857 | 2.486 | 22.371 | 4.914 |
| 5 | 2031-10-29 | 65.0 | 18.7 | 36.7 | 120.4 | 80.290 | 44.170 | 36.120 | 33.677 | 5.052 | 28.625 | 4.816 |
| 6 | 2032-10-29 | 75.0 | 19.2 | 37.4 | 131.6 | 88.316 | 46.204 | 42.112 | 39.669 | 7.140 | 32.528 | 4.606 |
| 7 | 2033-10-29 | 82.0 | 19.7 | 38.1 | 139.8 | 93.712 | 47.578 | 46.134 | 43.691 | 8.738 | 34.953 | 4.194 |
| 8 | 2034-10-29 | 88.0 | 20.2 | 38.8 | 147.0 | 98.588 | 48.608 | 49.980 | 47.537 | 9.983 | 37.554 | 4.116 |
| 9 | 2035-10-29 | 93.0 | 20.7 | 39.5 | 153.2 | 102.464 | 50.376 | 52.088 | 49.645 | 10.425 | 39.219 | 3.983 |
| 10 | 2036-10-29 | 95.0 | 21.2 | 40.2 | 156.4 | 104.570 | 51.394 | 53.176 | 50.733 | 10.654 | 40.079 | 3.910 |

### Owner cash

| P | Net income | D&A | Capex | ΔWC | Other loss | Owner cash | Margin | PV |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 47.730 | 8.297 | 5.268 | 10.143 | 0 | 40.616 | 30.8% | 37.201 |
| 2 | 45.282 | 7.543 | 5.700 | 4.470 | 0 | 42.655 | 29.9% | 35.784 |
| 3 | 6.621 | 6.159 | 3.399 | -3.831 | 20.000 | -6.788 | -6.0% | -5.216 |
| 4 | 22.371 | 5.117 | 3.276 | -1.830 | 0 | 26.042 | 23.8% | 18.328 |
| 5 | 28.625 | 2.847 | 3.853 | 0.700 | 0 | 26.919 | 22.4% | 17.352 |
| 6 | 32.528 | 3.200 | 4.343 | 1.792 | 0 | 29.594 | 22.5% | 17.472 |
| 7 | 34.953 | 3.536 | 4.613 | 1.312 | 0 | 32.563 | 23.3% | 17.609 |
| 8 | 37.554 | 3.734 | 4.704 | 1.152 | 0 | 35.432 | 24.1% | 17.549 |
| 9 | 39.219 | 3.924 | 4.749 | 0.992 | 0 | 37.402 | 24.4% | 16.967 |
| 10 | 40.079 | 4.093 | 4.692 | 0.512 | 0 | 38.968 | 24.9% | 16.191 |

### Operating balance sheet

| P | NWC | Net PP&E | Intangibles | IC ex-goodwill | Debt | Cumulative owner flow |
|---:|---:|---:|---:|---:|---:|---:|
| 1 | 19.755 | 7.095 | 17.337 | 52.187 | 61.079 | 40.616 |
| 2 | 24.225 | 11.085 | 11.504 | 54.814 | 61.079 | 83.272 |
| 3 | 20.394 | 13.011 | 6.818 | 48.223 | 61.079 | 76.483 |
| 4 | 18.564 | 14.649 | 3.339 | 44.552 | 61.079 | 102.525 |
| 5 | 19.264 | 16.455 | 2.539 | 46.258 | 61.079 | 129.445 |
| 6 | 21.056 | 18.298 | 1.839 | 49.193 | 61.079 | 159.039 |
| 7 | 22.368 | 19.975 | 1.239 | 51.582 | 61.079 | 191.602 |
| 8 | 23.520 | 21.445 | 0.739 | 53.704 | 61.079 | 227.034 |
| 9 | 24.512 | 22.671 | 0.339 | 55.522 | 61.079 | 264.436 |
| 10 | 25.024 | 23.609 | 0 | 56.633 | 61.079 | 303.403 |

### Partition tests

| P | R | F | Prod | Succ | AI | Software | SW streak | SW |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 0 | 0 | 3 | 0 | 0 | 34.5 | 0 | 0 |
| 2 | 0 | 0 | 3 | 0 | 0 | 35.0 | 0 | 0 |
| 3 | 0 | 1 | 2 | 0 | 0 | 35.5 | 0 | 0 |
| 4 | 0 | 1 | 2 | 0 | 0 | 36.0 | 0 | 0 |
| 5 | 0 | 1 | 3 | 1 | 0 | 36.7 | 0 | 0 |
| 6 | 0 | 1 | 3 | 1 | 0 | 37.4 | 0 | 0 |
| 7 | 0 | 1 | 3 | 1 | 0 | 38.1 | 0 | 0 |
| 8 | 0 | 1 | 3 | 1 | 0 | 38.8 | 0 | 0 |
| 9 | 0 | 1 | 3 | 1 | 0 | 39.5 | 0 | 0 |
| 10 | 0 | 1 | 3 | 1 | 0 | 40.2 | 0 | 0 |

Terminal revenue is $159.528B and owner cash $39.461B. Reinvestment rate is 3.4%; accounting RONIC is **58.8%**. The financing exposure has ended; surviving process/IP and software-switching moats support the terminal excess.

| PV P1–P10 | Terminal value | PV terminal | Excess cash | Equity | Per share |
|---:|---:|---:|---:|---:|---:|
| 189.236 | 549.603 | 228.359 | 15.975 | 433.570 | **$88.58** |

Rate sensitivity: **$103.17 / $88.58 / $77.62**. P5-ratio sensitivity: **$84.14**.

## O5 — Dual Erosion

### Income schedule

| P | End | AI | Non-AI | Software | Revenue | Gross profit | OpEx | Op income | Pretax | Tax | Net income | SBC |
|---:|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2027-10-29 | 70.0 | 17.0 | 33.0 | 120.0 | 81.240 | 35.640 | 45.600 | 43.157 | 6.905 | 36.252 | 7.800 |
| 2 | 2028-10-29 | 65.0 | 16.8 | 29.0 | 110.8 | 72.552 | 34.880 | 37.672 | 35.229 | 5.989 | 29.240 | 6.648 |
| 3 | 2029-10-29 | 55.0 | 16.5 | 24.0 | 95.5 | 60.530 | 33.790 | 26.740 | 24.297 | 4.373 | 19.923 | 5.253 |
| 4 | 2030-10-29 | 48.0 | 16.2 | 20.0 | 84.2 | 51.554 | 31.346 | 20.208 | 17.765 | 3.375 | 14.390 | 4.210 |
| 5 | 2031-10-29 | 45.0 | 16.0 | 18.0 | 79.0 | 47.210 | 29.830 | 17.380 | 14.937 | 2.987 | 11.949 | 3.555 |
| 6 | 2032-10-29 | 43.0 | 15.9 | 17.0 | 75.9 | 44.365 | 28.426 | 15.939 | 13.496 | 2.767 | 10.729 | 3.036 |
| 7 | 2033-10-29 | 42.0 | 15.8 | 16.5 | 74.3 | 42.815 | 26.469 | 16.346 | 13.903 | 2.920 | 10.983 | 2.601 |
| 8 | 2034-10-29 | 42.0 | 15.7 | 16.2 | 73.9 | 41.947 | 25.689 | 16.258 | 13.815 | 2.901 | 10.914 | 2.365 |
| 9 | 2035-10-29 | 43.0 | 15.7 | 16.2 | 74.9 | 42.285 | 25.433 | 16.853 | 14.409 | 3.026 | 11.383 | 2.247 |
| 10 | 2036-10-29 | 44.0 | 15.8 | 16.5 | 76.3 | 43.065 | 25.516 | 17.549 | 15.106 | 3.172 | 11.934 | 2.136 |

### Owner cash

| P | Net income | D&A | Capex | ΔWC | Owner cash | Margin | PV |
|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 36.252 | 8.180 | 4.200 | 8.388 | 31.844 | 26.5% | 29.166 |
| 2 | 29.240 | 7.163 | 3.324 | -0.272 | 33.351 | 30.1% | 27.978 |
| 3 | 19.923 | 5.928 | 2.388 | -2.448 | 25.911 | 27.1% | 19.910 |
| 4 | 14.390 | 4.658 | 1.852 | -2.650 | 19.845 | 23.6% | 13.966 |
| 5 | 11.949 | 1.985 | 1.580 | -0.780 | 13.134 | 16.6% | 8.466 |
| 6 | 10.729 | 1.990 | 1.518 | -0.465 | 11.666 | 15.4% | 6.888 |
| 7 | 10.983 | 2.012 | 1.635 | -0.240 | 11.600 | 15.6% | 6.273 |
| 8 | 10.914 | 2.052 | 1.774 | -0.060 | 11.252 | 15.2% | 5.573 |
| 9 | 11.383 | 2.123 | 2.022 | 0.150 | 11.334 | 15.1% | 5.141 |
| 10 | 11.934 | 2.247 | 2.289 | 0.210 | 11.681 | 15.3% | 4.853 |

### Operating balance sheet

| P | NWC | Net PP&E | Intangibles | IC ex-goodwill | Debt | Cumulative owner flow |
|---:|---:|---:|---:|---:|---:|---:|
| 1 | 18.000 | 6.144 | 17.337 | 49.481 | 61.079 | 31.844 |
| 2 | 17.728 | 8.138 | 11.504 | 45.370 | 61.079 | 65.194 |
| 3 | 15.280 | 9.284 | 6.818 | 39.382 | 61.079 | 91.106 |
| 4 | 12.630 | 9.958 | 3.339 | 33.927 | 61.079 | 110.951 |
| 5 | 11.850 | 10.353 | 2.539 | 32.742 | 61.079 | 124.085 |
| 6 | 11.385 | 10.581 | 1.839 | 31.805 | 61.079 | 135.752 |
| 7 | 11.145 | 10.804 | 1.239 | 31.188 | 61.079 | 147.352 |
| 8 | 11.085 | 11.025 | 0.739 | 30.849 | 61.079 | 158.604 |
| 9 | 11.235 | 11.325 | 0.339 | 30.899 | 61.079 | 169.938 |
| 10 | 11.445 | 11.706 | 0 | 31.151 | 61.079 | 181.619 |

### Partition tests

| P | R | F | Prod | Succ | AI | Software | SW streak | SW |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 0 | 0 | 3 | 0 | 0 | 33.0 | 0 | 0 |
| 2 | 0 | 0 | 3 | 0 | 0 | 29.0 | 1 | 0 |
| 3 | 0 | 0 | 2 | 0 | 0 | 24.0 | 2 | 0 |
| 4 | 0 | 0 | 2 | 0 | 0 | 20.0 | 3 | 1 |
| 5 | 0 | 0 | 2 | 0 | 0 | 18.0 | 4 | 1 |
| 6 | 0 | 0 | 2 | 0 | 0 | 17.0 | 5 | 1 |
| 7 | 0 | 0 | 2 | 0 | 0 | 16.5 | 6 | 1 |
| 8 | 0 | 0 | 2 | 0 | 0 | 16.2 | 7 | 1 |
| 9 | 0 | 0 | 2 | 0 | 0 | 16.2 | 8 | 1 |
| 10 | 0 | 0 | 2 | 0 | 0 | 16.5 | 9 | 1 |

Terminal revenue is $77.445B and owner cash $11.583B. Reinvestment rate is 4.0%; accounting RONIC is **37.8%**. This still requires a smaller protected/process-advantaged semiconductor base and sticky mission-critical software; without those structural moats, terminal return should fade to `r`.

| PV P1–P10 | Terminal value | PV terminal | Excess cash | Equity | Per share |
|---:|---:|---:|---:|---:|---:|
| 128.215 | 150.816 | 62.664 | 15.975 | 206.854 | **$42.26** |

Rate sensitivity: **$46.43 / $42.26 / $38.89**. P5-ratio sensitivity: **$41.68**.

## O6 — Restructuring Event

This path assumes the illustrative $43B peak RVS becomes a cash loss in P2. This is a severe judgment: Broadcom states RVS is not a direct cash outlay, collateral and re-leasing rank ahead of it, and realized exposure could be lower.

### Pre-event schedules

| P | End | AI | Non-AI | Software | Revenue | Gross profit | OpEx | Op income | Interest | Pretax | Tax | Net income | SBC |
|---:|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2027-10-29 | 60 | 17 | 33 | 110 | 71.240 | 43.740 | 27.500 | 2.443 | 25.057 | 4.009 | 21.048 | 7.700 |
| 2 | 2028-10-29 | 40 | 15 | 25 | 80 | 38.250 | 46.250 | -8.000 | 2.443 | -10.443 | 0 | -10.443 | 5.600 |

| P | Net income | D&A | Capex | ΔWC | RVS loss | Owner cash | Margin | PV |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 21.048 | 8.080 | 3.300 | 7.988 | 0 | 17.840 | 16.2% | 16.340 |
| 2 | -10.443 | 6.633 | 0.800 | -1.600 | 43.000 | -46.010 | -57.5% | -38.598 |

At P1, operating cash is $8B, NWC $17.600B, PP&E $5.344B, intangibles $17.337B, goodwill $97.801B and debt $61.079B. At the P2 event, cumulative owner flow is **−$28.170B**. Post-event common recovery is zero.

### Partition tests

| P | R | F | Prod | Succ | AI | Software | SW streak | SW |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 0 | 0 | 2 | 0 | 0 | 33 | 0 | 0 |
| 2 | 1 | 1 | 1 | 0 | 0 | 25 | 1 | 0 |
| 3 | 1 | 1 | 0 | 0 | 0 | 0 | 0 | 0 |
| 4 | 1 | 1 | 0 | 0 | 0 | 0 | 0 | 0 |
| 5 | 1 | 1 | 0 | 0 | 0 | 0 | 0 | 0 |
| 6 | 1 | 1 | 0 | 0 | 0 | 0 | 0 | 0 |
| 7 | 1 | 1 | 0 | 0 | 0 | 0 | 0 | 0 |
| 8 | 1 | 1 | 0 | 0 | 0 | 0 | 0 | 0 |
| 9 | 1 | 1 | 0 | 0 | 0 | 0 | 0 | 0 |
| 10 | 1 | 1 | 0 | 0 | 0 | 0 | 0 | 0 |

R has priority over F. PV of pre-event owner cash is **−$22.258B**. Adding excess cash gives **−$6.283B unfloored equity**. The common-equity floor therefore binds at **$0.00/share**.

## Valuation synthesis

| ID | Value/share | Probability | Weighted contribution | Terminal PV/equity | 8.18% | 9.18% | 10.18% | P5-ratio sensitivity |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
| O1 | 367.56 | 0.30 | 110.269 | 55.6% | 435.01 | 367.56 | 317.74 | 384.24 |
| O2 | 273.76 | 0.10 | 27.376 | 51.8% | 319.02 | 273.76 | 239.59 | 287.70 |
| O3 | 142.92 | 0.32 | 45.735 | 38.9% | 161.61 | 142.92 | 128.61 | 150.33 |
| O4 | 88.58 | 0.13 | 11.516 | 52.7% | 103.17 | 88.58 | 77.62 | 84.14 |
| O5 | 42.26 | 0.11 | 4.649 | 30.3% | 46.43 | 42.26 | 38.89 | 41.68 |
| O6 | 0.00 | 0.04 | 0.000 | 0.0% | 0.00 | 0.00 | 0.00 | 0.00 |
| **Scenario value** | **199.54** | **1.00** | **199.54** | — | — | — | — | — |

Material limitations are the unfiled post-Q3 cash movement, unusually large FY2027/FY2028 AI targets, undisclosed customer-level pricing and costs, the unresolved relationship between the older $29B and newer $43B RVS disclosures, accounting RONIC distortion from expensed R&D and outsourced fabrication, and assumed debt refinancing at unchanged normalized cash interest.

## Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | Platform Leader | 0.30 | $367.56 |
| O2 | Silicon Leader | 0.10 | $273.76 |
| O3 | Contract Harvest | 0.32 | $142.92 |
| O4 | Funding Break | 0.13 | $88.58 |
| O5 | Dual Erosion | 0.11 | $42.26 |
| O6 | Restructuring Event | 0.04 | $0.00 |
| **Probability-weighted scenario value** |  | **1.00** | **$199.54** |

## Change log

| Finding | ID | Probability before → after | Value before → after |
|---|---|---|---|
| AI targets achieved; structural silicon and software moats retained | O1 | 0.30 → 0.30 | Not modeled → $367.56 |
| AI targets achieved; software fracture passes | O2 | 0.10 → 0.10 | Not modeled → $273.76 |
| Finite AI harvest; successor test fails | O3 | 0.32 → 0.32 | Not modeled → $142.92 |
| $20B P3 funding/RVS loss without restructuring | O4 | 0.13 → 0.13 | Not modeled → $88.58 |
| AI and software erode; working capital is harvested | O5 | 0.11 → 0.11 | Not modeled → $42.26 |
| $43B cash-loss judgment; zero common recovery and equity floor | O6 | 0.04 → 0.04 | Not modeled → $0.00 |

Outcome table:  ID | Name | Probability | Per-share value  
Change log:     Finding | ID | Probability before -> after | Value before -> after