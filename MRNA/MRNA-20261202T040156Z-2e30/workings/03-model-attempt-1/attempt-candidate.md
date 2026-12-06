**Constants — December 1, 2026 | r = 0.0968 = 0.0506 U.S. Treasury 10-year nominal par yield + 0.0462 Damodaran implied U.S. equity risk premium, both dated December 1, 2026 | g = 0.025 | 428.620975 million diluted shares | $7,550 million estimated excess assets | L = 3,627 ÷ 2,964 = 1.2236842105263157894736842105 before lender limits | USD millions except per-share values, share counts and rates.** [U.S. Treasury, Daily Treasury Par Yield Curve CMT Rates, December 1 row, 10 Year](https://home.treasury.gov/?trk=article-ssr-frontend-pulse_little-text-block), [Aswath Damodaran, December 1 implied ERP, trailing 12 months with adjusted payout](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm)

## Outcome schedules and values

The five weigh-stage probabilities and operating outcomes are unchanged. Each going concern has ten annual periods, ending December 1, 2027 through December 1, 2036, with cash flows at period end. Sources were retrieved December 1, 2026, America/Chicago. Forecasts are judgments or calculations from the stated inputs. Tables round for display. The script uses decimal arithmetic, verifies that $121 discounted for two periods at 10% equals $100, and checks every annual operating balance sheet. [03-model-dcf.ps1](C:/Users/Dylan/projects/company-reports/MRNA/MRNA-20261202T040156Z-2e30/workings/03-model-dcf.ps1)

Moderna reports one segment. The schedules show vaccine sales, readiness and other revenue, and the separate melanoma and lung drivers within that segment. Oncology revenue is shown on a **50% external-sales-equivalent basis**, consistent with the weigh stage’s sizing convention. Corresponding oncology costs are attributed on the same basis. The contract generally shares costs and profits or losses equally. Moderna’s future GAAP revenue presentation remains unverified. [Moderna, FY2025 Form 10-K, Note 2, Segment Information](https://www.sec.gov/Archives/edgar/data/1682852/000168285226000033/mrna-20251231.htm), [Moderna, Q3 2026 Form 10-Q, Note 5, Merck collaboration](https://www.sec.gov/Archives/edgar/data/1682852/000168285226000197/mrna-20260930.htm)

**Schedule definitions.** Gross profit is after cost of sales. SBC is already expensed in gross profit, R&D or SG&A and is shown for reference. Net income is normalized income to common after interest, financing fees and modeled cash taxes. In the cash schedules, **ΔWC** is working-capital investment, **Other inv.** is signed other reinvestment, and **Claim** is an exceptional litigation payment. Owner cash flow is net income plus D&A, less capex, working-capital investment and other reinvestment, plus net borrowing. The displayed owner cash flow also deducts any separate claim payment. **Net fixed** includes net PP&E, intangibles and other net fixed operating assets. For every row, **$600 operating cash + closing working capital + net fixed = closing debt + operating equity**. Operating equity is the residual after removing excess assets. A negative figure can coexist with positive total equity value.

### A — Multi-Tumor Oncology

**$12.49 per share, unfloored and floored.** Melanoma scales first. A separate lung launch lifts period-5 revenue to $5.256 billion and period-10 revenue to $8.430 billion. Operating profit turns positive in period 6 and owner cash flow in period 7. The model uses $351 million of documented delayed-draw capacity and implies about $1.54 billion of cumulative additional owner funding at the trough after available excess assets. The value includes that funding through the negative annual cash flows.

| P | Vaccine | Other | Melanoma | Lung | Revenue | Gross profit | R&D | SG&A | SBC | EBIT | EBIT % | Interest | Tax | Net income |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2,505 | 187 | 34 | 0 | 2,726 | 1,708 | 2,797 | 1,060 | 470 | −2,149 | −78.9% | 56 | 35 | −2,241 |
| 2 | 2,632 | 190 | 323 | 0 | 3,145 | 1,983 | 2,800 | 1,080 | 480 | −1,897 | −60.3% | 60 | 32 | −1,989 |
| 3 | 2,744 | 190 | 765 | 0 | 3,699 | 2,350 | 2,780 | 1,120 | 485 | −1,550 | −41.9% | 72 | 28 | −1,650 |
| 4 | 2,800 | 190 | 1,148 | 0 | 4,138 | 2,665 | 2,750 | 1,150 | 490 | −1,235 | −29.8% | 81 | 26 | −1,341 |
| 5 | 2,856 | 190 | 1,488 | 723 | 5,256 | 3,279 | 2,640 | 1,210 | 500 | −571 | −10.9% | 90 | 24 | −685 |
| 6 | 2,800 | 170 | 1,658 | 1,615 | 6,243 | 3,863 | 2,375 | 1,300 | 510 | 188 | 3.0% | 269 | 22 | −103 |
| 7 | 2,640 | 168 | 1,828 | 2,635 | 7,271 | 4,529 | 2,160 | 1,350 | 520 | 1,019 | 14.0% | 294 | 44 | 682 |
| 8 | 2,492 | 168 | 1,913 | 3,315 | 7,887 | 4,927 | 2,070 | 1,320 | 535 | 1,537 | 19.5% | 294 | 102 | 1,141 |
| 9 | 2,420 | 168 | 1,989 | 3,587 | 8,164 | 5,054 | 2,120 | 1,450 | 550 | 1,484 | 18.2% | 294 | 98 | 1,093 |
| 10 | 2,475 | 175 | 2,040 | 3,740 | 8,430 | 5,165 | 2,200 | 1,500 | 565 | 1,465 | 17.4% | 294 | 96 | 1,075 |

| P | D&A | Capex | ΔWC | Other inv. | Net borrowing | Owner cash | PV owner cash | Closing WC | Net fixed | Debt | Operating equity |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 240 | 248 | −55 | 10 | −22 | −2,226 | −2,030 | −723 | 2,246 | 3,600 | −1,477 |
| 2 | 245 | 310 | 0 | 20 | 103 | −1,970 | −1,638 | −723 | 2,331 | 3,703 | −1,496 |
| 3 | 265 | 390 | 52 | 25 | 247 | −1,605 | −1,216 | −671 | 2,481 | 3,951 | −1,541 |
| 4 | 285 | 450 | 61 | 35 | 0 | −1,602 | −1,107 | −610 | 2,681 | 3,951 | −1,280 |
| 5 | 310 | 525 | 144 | 55 | 0 | −1,099 | −692 | −466 | 2,951 | 3,951 | −866 |
| 6 | 335 | 600 | 175 | 40 | 0 | −584 | −335 | −290 | 3,256 | 3,951 | −385 |
| 7 | 350 | 660 | 236 | 35 | 0 | 100 | 53 | −54 | 3,601 | 3,951 | 196 |
| 8 | 360 | 690 | 150 | 25 | 0 | 636 | 304 | 96 | 3,956 | 3,951 | 701 |
| 9 | 370 | 665 | 56 | 25 | 0 | 717 | 312 | 152 | 4,276 | 3,951 | 1,077 |
| 10 | 380 | 625 | 12 | 20 | 0 | 798 | 317 | 164 | 4,541 | 3,951 | 1,354 |

### B — Melanoma Franchise

**$11.21 per share, unfloored and floored.** Melanoma grows into a durable specialist business. Lung contributes no material sales. Lower expansion spending makes owner cash flow positive in period 5. Revenue reaches $4.534 billion in period 5 and $4.690 billion in period 10. Initial excess assets cover the modeled funding needs, leaving $2.27 billion at the trough on the undiscounted funding check.

| P | Vaccine | Other | Melanoma | Revenue | Gross profit | R&D | SG&A | SBC | EBIT | EBIT % | Interest | Tax | Net income |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2,505 | 187 | 34 | 2,726 | 1,708 | 2,797 | 1,060 | 470 | −2,149 | −78.9% | 56 | 35 | −2,241 |
| 2 | 2,632 | 190 | 323 | 3,145 | 1,983 | 2,420 | 1,080 | 450 | −1,517 | −48.2% | 60 | 32 | −1,609 |
| 3 | 2,744 | 190 | 765 | 3,699 | 2,350 | 2,120 | 1,090 | 420 | −860 | −23.3% | 69 | 28 | −958 |
| 4 | 2,800 | 190 | 1,148 | 4,138 | 2,665 | 1,850 | 1,050 | 390 | −235 | −5.7% | 72 | 26 | −333 |
| 5 | 2,856 | 190 | 1,488 | 4,534 | 2,933 | 1,530 | 1,000 | 360 | 403 | 8.9% | 81 | 31 | 291 |
| 6 | 2,800 | 170 | 1,658 | 4,628 | 2,975 | 1,340 | 970 | 330 | 665 | 14.4% | 277 | 30 | 358 |
| 7 | 2,640 | 168 | 1,828 | 4,636 | 2,948 | 1,280 | 950 | 320 | 718 | 15.5% | 305 | 29 | 385 |
| 8 | 2,492 | 168 | 1,913 | 4,572 | 2,838 | 1,130 | 910 | 310 | 798 | 17.5% | 305 | 41 | 453 |
| 9 | 2,420 | 168 | 1,989 | 4,577 | 2,795 | 1,160 | 925 | 315 | 710 | 15.5% | 305 | 37 | 368 |
| 10 | 2,475 | 175 | 2,040 | 4,690 | 2,827 | 1,190 | 945 | 320 | 692 | 14.8% | 305 | 36 | 351 |

| P | D&A | Capex | ΔWC | Other inv. | Net borrowing | Owner cash | PV owner cash | Closing WC | Net fixed | Debt | Operating equity |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 240 | 248 | −55 | 10 | −22 | −2,226 | −2,030 | −723 | 2,246 | 3,600 | −1,477 |
| 2 | 243 | 285 | 0 | 15 | 69 | −1,596 | −1,327 | −723 | 2,303 | 3,669 | −1,489 |
| 3 | 250 | 320 | 52 | 25 | 180 | −925 | −701 | −671 | 2,398 | 3,849 | −1,522 |
| 4 | 255 | 360 | 61 | 30 | 0 | −529 | −365 | −610 | 2,533 | 3,849 | −1,326 |
| 5 | 255 | 365 | 57 | 25 | 0 | 99 | 62 | −553 | 2,668 | 3,849 | −1,134 |
| 6 | 245 | 355 | 68 | 20 | 0 | 160 | 92 | −484 | 2,798 | 3,849 | −935 |
| 7 | 231 | 345 | 114 | 15 | 0 | 142 | 74 | −370 | 2,927 | 3,849 | −693 |
| 8 | 220 | 350 | 68 | 15 | 0 | 240 | 114 | −302 | 3,072 | 3,849 | −480 |
| 9 | 215 | 345 | 23 | 10 | 0 | 204 | 89 | −279 | 3,212 | 3,849 | −316 |
| 10 | 215 | 340 | −6 | 10 | 0 | 223 | 88 | −285 | 3,347 | 3,849 | −187 |

### C — Respiratory Refocus

**$13.06 per share, unfloored and floored.** The model removes the costly oncology expansion as the path resolves, retains recurring local procurement, and pays down $1.5 billion of notes at maturity. Period-5 and period-10 revenue are $3.046 billion and $2.650 billion. This outcome has the highest modeled value because its smaller development and capacity program preserves more cash during the first six periods. A has substantially higher terminal earnings, but they arrive after larger discounted funding requirements.

| P | Vaccine | Other | Revenue | Gross profit | R&D | SG&A | SBC | EBIT | EBIT % | Interest | Tax | Net income |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2,505 | 187 | 2,692 | 1,697 | 2,797 | 1,060 | 470 | −2,160 | −80.2% | 56 | 35 | −2,251 |
| 2 | 2,632 | 190 | 2,822 | 1,834 | 1,820 | 910 | 380 | −896 | −31.7% | 60 | 30 | −986 |
| 3 | 2,744 | 190 | 2,934 | 1,936 | 1,200 | 770 | 305 | −34 | −1.1% | 64 | 25 | −123 |
| 4 | 2,800 | 190 | 2,990 | 1,988 | 840 | 670 | 250 | 478 | 16.0% | 51 | 29 | 398 |
| 5 | 2,856 | 190 | 3,046 | 2,010 | 750 | 625 | 225 | 635 | 20.9% | 57 | 35 | 543 |
| 6 | 2,800 | 170 | 2,970 | 1,931 | 685 | 600 | 210 | 646 | 21.7% | 162 | 30 | 454 |
| 7 | 2,640 | 168 | 2,808 | 1,797 | 640 | 560 | 200 | 597 | 21.3% | 178 | 26 | 394 |
| 8 | 2,492 | 168 | 2,659 | 1,662 | 600 | 535 | 195 | 527 | 19.8% | 178 | 30 | 319 |
| 9 | 2,420 | 168 | 2,588 | 1,591 | 625 | 540 | 195 | 426 | 16.5% | 178 | 25 | 223 |
| 10 | 2,475 | 175 | 2,650 | 1,603 | 650 | 555 | 195 | 398 | 15.0% | 178 | 24 | 196 |

| P | D&A | Capex | ΔWC | Other inv. | Net borrowing | Owner cash | PV owner cash | Closing WC | Net fixed | Debt | Operating equity |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 240 | 223 | −59 | 5 | −22 | −2,203 | −2,008 | −727 | 2,216 | 3,600 | −1,511 |
| 2 | 220 | 175 | −35 | 5 | 0 | −910 | −757 | −762 | 2,176 | 3,600 | −1,586 |
| 3 | 205 | 175 | −1 | 10 | 0 | −102 | −77 | −763 | 2,156 | 3,600 | −1,607 |
| 4 | 185 | 185 | 15 | 12 | 0 | 371 | 256 | −748 | 2,168 | 3,600 | −1,580 |
| 5 | 175 | 195 | 16 | 10 | 0 | 497 | 313 | −731 | 2,198 | 3,600 | −1,533 |
| 6 | 160 | 200 | 48 | 8 | −1,500 | −1,142 | −656 | −683 | 2,246 | 2,100 | 63 |
| 7 | 150 | 205 | 93 | 8 | 0 | 237 | 124 | −590 | 2,309 | 2,100 | 219 |
| 8 | 145 | 210 | 58 | 6 | 0 | 191 | 91 | −532 | 2,380 | 2,100 | 348 |
| 9 | 142 | 212 | 14 | 6 | 0 | 133 | 58 | −518 | 2,456 | 2,100 | 439 |
| 10 | 140 | 215 | −13 | 5 | 0 | 129 | 51 | −530 | 2,536 | 2,100 | 506 |

### D — Procurement Erosion

**$2.26 per share, unfloored and floored.** Lower replacement awards, loss of advance funding, and the footprint exit reduce revenue from $1.965 billion in period 5 to $1.365 billion in period 10. This middle case includes the full $1.3 billion litigation payment. Smaller facilities and partner distribution allow positive mature operating earnings. The estimated funding deficit reaches $1.15 billion after the modeled excess assets, so the solvent outcome depends on owner support and the ability to close the assumed disposals and refinancing.

| P | Vaccine | Other | Revenue | Gross profit | R&D | SG&A | SBC | EBIT | EBIT % | Interest | Tax | Net income |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2,505 | 187 | 2,692 | 1,697 | 2,797 | 1,060 | 470 | −2,160 | −80.2% | 56 | 35 | −2,251 |
| 2 | 2,338 | 165 | 2,503 | 1,514 | 1,800 | 905 | 350 | −1,191 | −47.6% | 60 | 27 | −1,278 |
| 3 | 2,200 | 150 | 2,350 | 1,363 | 1,150 | 715 | 270 | −502 | −21.4% | 64 | 20 | −586 |
| 4 | 2,019 | 155 | 2,174 | 1,217 | 700 | 545 | 200 | −28 | −1.3% | 51 | 16 | −95 |
| 5 | 1,815 | 150 | 1,965 | 1,071 | 520 | 460 | 170 | 91 | 4.6% | 55 | 13 | 23 |
| 6 | 1,705 | 115 | 1,820 | 956 | 455 | 400 | 145 | 101 | 5.5% | 38 | 11 | 51 |
| 7 | 1,375 | 130 | 1,505 | 753 | 420 | 325 | 130 | 8 | 0.5% | 38 | 10 | −41 |
| 8 | 1,238 | 110 | 1,348 | 687 | 345 | 260 | 120 | 82 | 6.1% | 38 | 12 | 32 |
| 9 | 1,238 | 100 | 1,338 | 696 | 365 | 265 | 120 | 66 | 4.9% | 38 | 11 | 16 |
| 10 | 1,265 | 100 | 1,365 | 710 | 370 | 270 | 120 | 70 | 5.1% | 38 | 11 | 20 |

| P | D&A | Capex | ΔWC | Other inv. | Net borrowing | Claim | Owner cash | PV owner cash | Closing WC | Net fixed | Debt | Operating equity |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 240 | 223 | −59 | 0 | −22 | 1,300 | −3,498 | −3,189 | −727 | 2,211 | 3,600 | −1,516 |
| 2 | 218 | 160 | 101 | 0 | 0 | 0 | −1,321 | −1,098 | −626 | 2,153 | 3,600 | −1,473 |
| 3 | 190 | 110 | 109 | −120 | 0 | 0 | −495 | −375 | −517 | 1,953 | 3,600 | −1,564 |
| 4 | 150 | 88 | 126 | 0 | 0 | 0 | −158 | −110 | −391 | 1,891 | 3,600 | −1,500 |
| 5 | 115 | 80 | 96 | −90 | −200 | 0 | −148 | −93 | −295 | 1,766 | 3,400 | −1,329 |
| 6 | 90 | 70 | 76 | 0 | −3,000 | 0 | −3,005 | −1,726 | −218 | 1,746 | 400 | 1,728 |
| 7 | 68 | 60 | 98 | −70 | 0 | 0 | −61 | −32 | −120 | 1,668 | 400 | 1,748 |
| 8 | 58 | 60 | 40 | 0 | 0 | 0 | −9 | −4 | −81 | 1,670 | 400 | 1,789 |
| 9 | 51 | 62 | 5 | 0 | 0 | 0 | 1 | 0 | −76 | 1,681 | 400 | 1,805 |
| 10 | 50 | 65 | 1 | 0 | 0 | 0 | 4 | 2 | −75 | 1,696 | 400 | 1,821 |

### E — Financial Restructuring

**$0.00 per share to common.** The illustrative period-5 realization yields $1,700 million, comprising $600 million of remaining cash, $900 million from saleable operating assets and rights, and $200 million of net working-capital realization. Claims total $5,150 million, comprising $3,600 million of principal, $250 million of priority and wind-down costs, and the $1,300 million litigation claim. That leaves a **$3,450 million deficit**, equivalent to **−$5.07 per share** discounted five periods at 9.68% before the common-equity floor. Assets and wind-down costs are judgments. Even eliminating the litigation claim leaves a $2,150 million shortfall. Dendreon’s sale establishes that a personalized therapy can retain asset value in a restructuring. Moderna’s pledge and principal are from its own filings. [Moderna, Q3 2026 Form 10-Q, balance sheet and Notes 11–12](https://www.sec.gov/Archives/edgar/data/1682852/000168285226000197/mrna-20260930.htm), [Arbutus/Genevant settlement, §§3.2–3.3](https://www.sec.gov/Archives/edgar/data/1682852/000168285226000060/exhibit10133126.htm), [Dendreon, February 2015 Form 8-K, Item 2.01](https://www.sec.gov/Archives/edgar/data/1107332/000119312515069760/d882322d8k.htm)

### Terminal year and valuation bridge

All terminal-year net borrowing is zero. NOPAT uses the 25% normalized operating tax rate. Terminal cash flow deducts the required net investment from normalized terminal net income. Remaining federal loss carryforwards are valued as a **finite** cash-tax adjustment to the terminal outlook. Terminal capex below is the gross amount implied by the required reinvestment formula, after rolling the period-10 D&A, working-capital and other-investment bases forward.

| ID | Revenue | EBIT | Interest | Normal tax | Normal net income | NOPAT | Net investment | D&A | Implied capex | ΔWC | Other inv. | Owner cash | Terminal value at P10 |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| A | 8,641 | 1,501 | 294 | 302 | 906 | 1,126 | 291 | 390 | 656 | 4 | 21 | 615 | 8,566 |
| B | 4,807 | 710 | 305 | 106 | 299 | 532 | 137 | 220 | 355 | −7 | 10 | 162 | 2,255 |
| C | 2,716 | 408 | 178 | 64 | 167 | 306 | 79 | 144 | 231 | −13 | 5 | 88 | 1,220 |
| D | 1,399 | 72 | 38 | 17 | 16 | 54 | 14 | 51 | 67 | −2 | 0 | 2 | 33 |

| ID | PV of annual owner cash | PV of terminal value | PV of finite tax shield | Excess assets | Unfloored per share | Floored per share |
|---|---:|---:|---:|---:|---:|---:|
| A | −6,033 | 3,400 | 436 | 7,550 | $12.49 | **$12.49** |
| B | −3,903 | 895 | 261 | 7,550 | $11.21 | **$11.21** |
| C | −2,605 | 484 | 167 | 7,550 | $13.06 | **$13.06** |
| D | −6,625 | 13 | 31 | 7,550 | $2.26 | **$2.26** |
| E | Recovery schedule | — | — | Included in recovery | −$5.07 | **$0.00** |

## Material assumptions and evidence

**Valuation-date cash and period 1, all going concerns.** FY2026 inputs are $2,333 revenue, $1,700 cost of sales, $2,700 R&D, $1,000 SG&A and $200 capex, from management’s November framework using the revenue-range midpoint. Subtracting the nine-month actuals of $1,847, $1,366, $1,883, $671 and $146 gives Q4 estimates of $486, $334, $817, $329 and $54. December uses $125 product revenue, $12 other revenue, $110 cost of sales and one third of Q4 R&D, SG&A and capex. October–November therefore has $349 of revenue and a $639 operating loss. The estimated cash movement is **+$184**, comprising −$639 EBIT, +$45 D&A, −$36 capex, −$8 taxes, −$10 interest paid, +$42 interest earned on reserves, +$795 seasonal working-capital release and −$5 lease principal. December’s separate estimated cash increase is $40 using −$355 EBIT, +$23 D&A, −$18 capex, −$4 taxes, −$4 interest paid, +$21 interest receipts, +$381 working-capital release and −$4 lease principal. This reconciles $7,976 at September 30 to $8,160 at valuation and $8,200 at fiscal year-end, the midpoint of guidance. The timing of the cash movement is judgment. The company had $1,367 of September receivables against $184 at the previous December, which supports the direction and size of seasonal collections. The October–November movement is in opening assets. December operating movements are in period 1, with reserve interest excluded from forecast earnings. [Moderna, Q3 2026 Form 10-Q, pp. 6–7 and 11](https://www.sec.gov/Archives/edgar/data/1682852/000168285226000197/mrna-20260930.htm), [Moderna, November 6 Form 8-K exhibit, 2026 Financial Framework](https://www.sec.gov/Archives/edgar/data/1682852/000168285226000194/exhibit9912026q3pressrelea.htm)

January–November 2027 uses **42.5 million** respiratory dose equivalents at **$56**, plus $175 readiness and other revenue. Costs are $885 vaccine cost of sales, $2,525 R&D, $950 SG&A and $205 capex, with $217 D&A and $430 SBC embedded in expenses. A and B add 400 melanoma courses and $25 launch capex within period 1. The resulting period-1 cash operating expenses are about $4.14 billion for C and D and $4.17 billion for A and B, compared with management’s approximately $4 billion FY2027 framework. Commercial preparation and the inclusion of December 2026 explain the modest difference. The modeled respiratory gross margin of 63.0% allows for smaller off-season volume and less absorption than the September quarter, when reported cost of sales was $318 against $1,313 in revenue. It is closer to the full-year normalized economics. The $876 settlement charge was booked before the valuation date. [Moderna, Q3 2026 Form 10-Q, pp. 7 and 38–40](https://www.sec.gov/Archives/edgar/data/1682852/000168285226000197/mrna-20260930.htm), [Moderna, November 12 Analyst Day, Financial Updates and footnote 1](https://www.nasdaq.com/press-release/moderna-outlines-next-phase-growth-analyst-day-2026-11-12)

**Revenue growth and comparison with weigh.** After period 1, A–C use respiratory volumes of **47, 49, 50, 51, 50, 48, 45.3, 44 and 45 million** with net prices of **$56 through period 6 and $55 thereafter**. New flu and combination access and continued government supply support the early increase. From period 6, contract maturity and lower-priced mix offset expansion. The UK readiness agreement’s disclosed December 2032 expiry falls between periods 6 and 7. D uses **42.5, 40, 36.7, 33, 31, 25, 22.5, 22.5 and 23 million at $55**. Weaker tenders start earlier and the larger contract roll-off appears in periods 7–8. Annual readiness and other revenue are shown in the schedules. The remaining product sales are supported by existing route-to-market agreements, with no blockbuster attributed to unproven ancillary programs. CDC contract prices vary substantially by vaccine, so the $55–$56 realized blend is a judgment after mix and deductions. [UKHSA, Vaccine Prospectus, competitive procurement and Moderna contract, p. 22](https://assets.publishing.service.gov.uk/media/6a8ecd1a01bbff0bf8f97a04/Vaccine_Prospectus_-_The_National_Immunisation_Programme_and_vaccine_products.pdf#page=22), [Moderna, Q3 Form 10-Q, Notes 3–4](https://www.sec.gov/Archives/edgar/data/1682852/000168285226000197/mrna-20260930.htm), [CDC, 2026 Adult COVID-19 vaccine price list, p. 1](https://www.cdc.gov/vaccines-for-children/media/pdfs/2026/09/Adult-COVID-19-Vaccine-Price-List_SEP_18-update.pdf), [CDC, 2026 Adult Influenza Vaccine Price List, p. 1](https://www.cdc.gov/vaccines-for-children/media/pdfs/2026/08/Adult-Influenza-Vaccine-Price-List-09-01-26.pdf)

A and B use **0.4, 3.8, 9, 13.5, 17.5, 19.5, 21.5, 22.5, 23.4 and 24 thousand** melanoma courses. A adds **8.5, 19, 31, 39, 42.2 and 44 thousand** lung courses in periods 5–10. The price is the weigh-stage judgment of **$170,000 worldwide net per course**, of which $85,000 is attributed to Moderna for revenue sizing. The melanoma ramp starts with a limited late-2027 launch and slows as coverage and eligible centers mature. Lung begins after INTerpath-002’s estimated June 2030 primary completion and expands as later studies and capacity support the case. The largest manufacturing build is tied to the volume increase in periods 5–8. Period-5 and period-10 revenue in every case remain within 3% of the rounded weigh figures. Period-10 growth is **3.26% A, 2.48% B, 2.42% C and 2.06% D**. All are within two percentage points of 2.5% as the main cohort and procurement transitions are already in the forecast. [Moderna, Q3 2026 Form 10-Q, Note 5 and Item 2, INTerpath-001](https://www.sec.gov/Archives/edgar/data/1682852/000168285226000197/mrna-20260930.htm), [Merck, INTerpath-002, Study Overview](https://clinicaltrials.gov/study/NCT06077760), [Merck, INTerpath-009 and INTerpath-014, Study Overview](https://clinicaltrials.gov/study/NCT06623422), [INTerpath-014](https://clinicaltrials.gov/study/NCT07513376), [Tempus, October 7 collaboration, logistics and sequencing scope](https://tempus.gcs-web.com/news-releases/news-release-details/tempus-announces-multi-year-collaboration-moderna-and-merck), [CBO, Budget and Economic Outlook 2026–2036, Table 2-1](https://www.cbo.gov/system/files/2026-02/61882-Outlook-2026.pdf#page=35)

**Gross margin and operating expenses.** For A–C, respiratory gross margin after period 1 is **65%, 66%, 66.5%, 66%, 65%, 64%, 62.5%, 61.5% and 60.5%**. Existing plants initially absorb more volume, then lower-priced mix, competition and procurement pressure reduce the margin. FY2025’s comparable margin was 54.3%, and trailing normalized margin excluding the settlement charge was 62.2%. In D, margins after period 1 are **60.5%, 58%, 56%, 54.5%, 52.5%, 50%, 51%, 52% and 52%**. Volume loss reduces absorption through period 7, followed by a smaller footprint and partner supply. Contract royalties, including Blackstone’s low-single-digit sales royalty, remain in gross costs. The timing and thresholds for Blackstone’s separate sales milestones are undisclosed. The forecast assumes no discrete payment for an unverified tier. [Moderna, FY2025 Form 10-K, pp. 86–92](https://www.sec.gov/Archives/edgar/data/1682852/000168285226000033/mrna-20251231.htm), [Moderna, Q3 Form 10-Q, Notes 5 and 7 and Item 2, Cost of Sales](https://www.sec.gov/Archives/edgar/data/1682852/000168285226000197/mrna-20260930.htm), [Novavax, Q3 2026 Form 10-Q, Sanofi commercialization agreement](https://www.sec.gov/Archives/edgar/data/1000694/000100069426000022/nvax-20260930.htm)

Melanoma gross margins are **31%, 46%, 54%, 59%, 62%, 63%, 63%, 61.5%, 60.5% and 60%**. A’s launched lung margins are **48%, 55%, 60%, 63%, 63% and 62.5%**. Launch-period costs reflect low initial plant use, sequencing and orders that fail to become completed courses. Mature margins imply worldwide cost of sales of about $68,000 per melanoma course and $63,750 per lung course at the assumed net price. These are judgments. Iovance’s ~$173 million of cost of sales against ~$264 million of 2025 product revenue helps anchor the early margin, and Moderna’s existing site and staged automation support the modeled improvement. The mature margins retain more costs than a simple drug-royalty stream. R&D and SG&A are the annual amounts shown above, including SBC. A continues material trials and commercial support through the lung ramp. B progressively stops broader investment as evidence and labels narrow the opportunity. C pares back to vaccine updates, trials and contracting in periods 2–5. D cuts further and absorbs a utilization dip around the major procurement losses. A–C rebuild some lifecycle and commercial spending after period 8. [Iovance, FY2025 Form 10-K, Item 7, Revenue and Cost of Sales](https://www.sec.gov/Archives/edgar/data/1425205/000110465926018899/iova-20251231x10k.htm), [Moderna, November 12 Analyst Day, Marlborough and Financial Updates](https://www.nasdaq.com/press-release/moderna-outlines-next-phase-growth-analyst-day-2026-11-12), [Moderna, Q3 2026 Form 10-Q, Notes 5 and 13](https://www.sec.gov/Archives/edgar/data/1682852/000168285226000197/mrna-20260930.htm)

**Reinvestment and operating balance sheet.** September operating working assets were $2,244 and operating working liabilities were $2,117. They include commercial receivables and inventory, including $69 noncurrent inventory and $87 noncurrent prepayments, and deduct payables, accrued costs, working other liabilities and current and noncurrent deferred revenue. Collaboration and development funding balances are operating because they arise from those activities. The net $127 rolls to negative $668 after modeled collections. A–C use respiratory closing working capital of **−27%, −27%, −26%, −25%, −24%, −23%, −21%, −20%, −20% and −20%** of corresponding revenue, plus **12% of attributed oncology revenue** where applicable. D’s seasonal customer funding weakens from **−27%** to **−5.5%**, with the intervening ratios **−25%, −22%, −18%, −15%, −12%, −8%, −6% and −5.7%**. The borrowing comparison uses the net change, so losing a customer advance consumes cash. [Moderna, Q3 2026 Form 10-Q, Notes 3, 5 and 7–9](https://www.sec.gov/Archives/edgar/data/1682852/000168285226000197/mrna-20260930.htm), [Iovance, FY2025 Form 10-K, working capital and inventory](https://www.sec.gov/Archives/edgar/data/1425205/000110465926018899/iova-20251231x10k.htm)

Net fixed operating assets begin at $2,228 after the stub. They roll forward by capex, less D&A, plus other reinvestment. Operating lease assets and liabilities enter this opening balance net at $34, with rent in operating costs. Finance lease assets remain in PP&E and the obligations are financing, with $22 of remaining principal repaid in period 1. Pension and postretirement items, to the extent embedded in mixed other balances, are operating. I found no separately quantified material funded deficit to deduct. Historical cash PP&E capex was $707, $1,051 and $192 in FY2023–25, then $185 trailing. A’s build peaks at $690 with two programs scaling, B’s at $365 with one, and C’s steady capex is close to the recent footprint. D assumes $120, $90 and $70 of disposal proceeds in periods 3, 5 and 7, at modeled carrying value. Positive other investment is limited to commercial licenses or acquired rights, with internal R&D expensed. [Moderna, FY2025 Form 10-K, cash-flow statement and Notes 2, 10 and 12](https://www.sec.gov/Archives/edgar/data/1682852/000168285226000033/mrna-20251231.htm), [Moderna, Q3 2026 Form 10-Q, pp. 8, 11 and Notes 8–10](https://www.sec.gov/Archives/edgar/data/1682852/000168285226000197/mrna-20260930.htm), [Iovance, FY2025 Form 10-K, Commercial Manufacturing and PP&E](https://www.sec.gov/Archives/edgar/data/1425205/000110465926018899/iova-20251231x10k.htm), [Novavax, FY2024 Form 10-K, asset disposition and partnering](https://www.sec.gov/Archives/edgar/data/1000694/000100069425000004/nvax-20241231.htm)

**Excess assets, shares and credit limits.** The $7,550 opening excess comprises $8,160 estimated cash and investments less a $600 operating reserve, plus $45 accrued investment interest and $2 quoted equity investments, less a $57 net legacy tax claim. The tax claim uses $258 of long-term tax liabilities less $161 of noncurrent and $40 of current tax receivables. The $1 restricted cash balance sits outside cash and investments and receives no separate value. I found no quantified additional trapped cash. The $600 reserve is a judgment based on ordinary operations and the $500 credit-agreement liquidity threshold. The filed $82 deferred-tax asset is left out of invested and excess assets because future usable tax relief is modeled as cash flow. September invested capital is **$6,837 book equity + $3,549 term and note carrying value + $27 finance leases − $7,366 September excess assets − $82 deferred-tax asset − $1 restricted cash = $2,964**. Gross face debt including finance leases is $3,627. Valuation-date operating capital is $2,160 versus $3,622 opening debt. The share count holds research’s 404.621 million latest basic shares plus 24 million award dilution constant. The convertibles stay in the debt schedule. Their issuance costs and capped-call cash premium are already reflected in reported cash. The base cases assume debt settlement or refinancing. A and B’s potential conversion and capped-call economics remain outside that financing assumption. [Moderna, Q3 2026 Form 10-Q, cover, cash-flow statement, Notes 6, 8–11 and 15](https://www.sec.gov/Archives/edgar/data/1682852/000168285226000197/mrna-20260930.htm)

**Borrowing, refinancing and litigation.** Through period 3, positive net reinvestment can draw at the calculated \(L\), with the first $400 delayed-draw commitment as the cumulative ceiling. The $500 approval-dependent commitment provides no modeled proceeds. This produces draws of $351 in A, $249 in B and zero in C. D makes no new draw under its contracting and retrenchment path. Undrawn fees of 0.50%, 1.00% and 1.50% use approximate annual opening availability through expiry. The initial term rate is **8.48%**, the September rate of 9.23% less the amendment’s 75 basis points. The 0% notes accrue no modeled cash coupon before March 2032. Existing cash interest is charged on opening balances. Replacement interest begins when each maturity passes, with three quarters of replacement-note interest in period 6. A and B refinance the full remaining term and note balances at **8.00%/7.25%** and **8.50%/7.75%**, respectively. C refinances the term and $1,500 of notes at **9.00%/8.25%**, leaving about 2.2× period-10 EBIT coverage. D repays $200 of term principal and all notes, with a $400 replacement term at **9.50%** and about 1.8× mature EBIT coverage. Replacement size, rates and a one-time **1%** refinancing fee are judgments. A and D rely on owner contributions at the trough, at the common discount rate and without issuing shares. No incremental credit is assumed after existing commitments expire. A–C assume the Arbutus/Genevant matter resolves without an additional payment before it restricts funding. D pays the full $1,300 in period 1. The $950 paid in July is reflected in the starting cash. [Moderna, Q3 2026 Form 10-Q, Notes 11–12](https://www.sec.gov/Archives/edgar/data/1682852/000168285226000197/mrna-20260930.htm), [Moderna, November credit amendment, Item 1.01 and Exhibit 10.1 §2.11](https://www.sec.gov/Archives/edgar/data/1682852/000168285226000208/mrna-20261109.htm), [Arbutus/Genevant settlement, §§3.2–3.3 and 3.11](https://www.sec.gov/Archives/edgar/data/1682852/000168285226000060/exhibit10133126.htm)

**Taxes and historical returns.** Cash taxes paid were $26 in FY2025 and $197 in FY2024, with a $357 net refund in FY2023. The FY2025 provision was $54 on a pretax loss, and 9M 2026 had a $33 provision due primarily to foreign taxable subsidiaries. The model uses the 21% federal rate and a 4% state and foreign rate on positive pretax income, subject to a foreign and state floor of $35 in period 1, falling by case to $20 in A and B, $15 in C and $10 in D. The $5,200 starting modeled federal loss pool uses the filed $4,100 at FY2025 plus $1,100 estimated through November 2026. The model adds 75% of subsequent losses to the federal pool, limits use to 80% of positive taxable income and recognizes no tax credit for losses as incurred. It allows $75 of the $111 filed federal R&D credits through period 7, with use capped at half of modeled federal liability. Exact federal expiry vintages, state usability and international tax mix are unverified. State and foreign NOL and credit balances receive no separate modeled benefit. The period-10 federal NOL remaining is $7,617 A, $7,036 B, $5,471 C and $8,145 D. The terminal formulas use normalized federal taxes and add the present value of the temporary difference as those pools are used. [Moderna, FY2025 Form 10-K, p. 107 and Note 14](https://www.sec.gov/Archives/edgar/data/1682852/000168285226000033/mrna-20251231.htm), [Moderna, Q3 Form 10-Q, Note 14](https://www.sec.gov/Archives/edgar/data/1682852/000168285226000197/mrna-20260930.htm), [IRS, Form 1120 Instructions, Schedule J](https://www.irs.gov/instructions/i1120), [IRS, Form 172 Instructions, post-2017 NOL limit](https://www.irs.gov/instructions/i172)

Illustrative historical ROIC used normalized EBIT after tax with no loss credit, divided by average operating invested capital. The historical capital proxy adds book financing debt and finance leases to equity and removes cash and marketable investments above the same $600 reserve. Year-end capital was $2,576 in FY2022, $1,748 in FY2023, $2,044 in FY2024 and $1,750 in FY2025. The resulting ROIC was **−196.1%, −208.1% and −162.0%** in FY2023–25. FY2022’s $7,065 normalized NOPAT came from pandemic procurement, and its average capital denominator is distorted by negative FY2021 operating invested capital. These are book-capital comparisons with internally generated R&D expensed. The terminal model uses **R = r = 9.68%** and reinvests **2.5% ÷ 9.68% = 25.83% of NOPAT**. Mature capex implied by the formula is roughly 4%–7% above period-10 capex in dollar terms, including 2.5% terminal revenue growth. The schedules keep the period-10 operating margin and working-capital intensity. The required return determines the final gross capex amount. [Moderna, FY2022 Form 10-K, consolidated statements and lease note](https://www.sec.gov/Archives/edgar/data/1682852/000168285223000011/mrna-20221231.htm), [Moderna, FY2024 Form 10-K, balance sheets and lease note](https://www.sec.gov/Archives/edgar/data/1682852/000168285225000022/mrna-20241231.htm), [Moderna, FY2025 Form 10-K, pp. 102–103 and Note 10](https://www.sec.gov/Archives/edgar/data/1682852/000168285226000033/mrna-20251231.htm)

## Persistence

The U.S. respiratory patents protect covered claims into 2041. Their scope, the availability of separately approved substitutes, and the finite procurement terms limit protection on the next dollar of group investment. The modeled oncology ramps rely on evidence and delivery capability. Neither establishes a durable barrier that earns a group-wide return premium beyond period 10. [Moderna, FY2025 Form 10-K, Intellectual Property, p. 28](https://www.sec.gov/Archives/edgar/data/1682852/000168285226000033/mrna-20251231.htm), [UKHSA, Vaccine Prospectus, p. 22](https://assets.publishing.service.gov.uk/media/6a8ecd1a01bbff0bf8f97a04/Vaccine_Prospectus_-_The_National_Immunisation_Programme_and_vaccine_products.pdf#page=22)

| ID | Last period and its operating margin | What the margin rests on | Moat beyond it | Return on new capital R | Benchmark or peer for R |
|---|---|---|---|---:|---|
| A | 10, **17.4%** | 60% melanoma and 62.5% lung gross margins after utilization improves, with $3.7B of continuing R&D and SG&A | Narrow U.S. respiratory rights persist. No qualifying protection on the larger oncology franchise. | **9.68%** | None at r |
| B | 10, **14.8%** | Mature melanoma and mixed respiratory gross profit, with $2.135B of operating expenses and ongoing commercial competition | Narrow U.S. respiratory rights persist. The replacement-contract and melanoma economics remain contestable. | **9.68%** | None at r |
| C | 10, **15.0%** | 60.5% respiratory gross margin, $650M lifecycle R&D and $555M SG&A | U.S. product claims protect covered copies. Independent substitutes and competitive renewals constrain the return on new capital. | **9.68%** | None at r |
| D | 10, **5.1%** | 52% gross margin at a smaller footprint with $640M of R&D and SG&A | The procurement moat erodes. Residual U.S. patent rights protect a narrow set of uses. | **9.68%** | None at r |

## Sensitivities

Values are floored USD per share. The rate cases rerun the DCF and terminal \(R\) at the revised rate. Without new borrowing removes incremental draws while keeping the modeled maturity refinancing and scheduled paydowns. The ratio sensitivity holds **period-8 EBIT margin, capex/revenue, D&A/revenue and closing working capital/revenue** from period 9 forward, with the terminal investment formula still applied. In D, the higher rate reduces the present cost of large later principal payments enough to raise current value.

| ID | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at the pre-fade year |
|---|---:|---:|---:|---:|
| A | $14.03 | $11.29 | $12.37 | $13.98 |
| B | $11.54 | $10.93 | $11.18 | $12.50 |
| C | $13.24 | $12.90 | $13.06 | $14.38 |
| D | $1.87 | $2.63 | $2.26 | $2.45 |
| E | $0.00 | $0.00 | $0.00 | — |

## Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| A | Multi-Tumor Oncology | 0.30 | $12.49 |
| B | Melanoma Franchise | 0.35 | $11.21 |
| C | Respiratory Refocus | 0.20 | $13.06 |
| D | Procurement Erosion | 0.10 | $2.26 |
| E | Financial Restructuring | 0.05 | $0.00 |
| | **Probability-weighted value** | **1.00** | **$10.51** |