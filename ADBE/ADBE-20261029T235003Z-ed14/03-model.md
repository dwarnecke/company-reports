# ADBE — Model

**Valuation date:** 2026-10-29. **Currency:** USD millions except per-share amounts. **Periods:** twelve months ending each October 29; P1 ends 2027-10-29 and P10 ends 2036-10-29. **Calculation:** PowerShell `[decimal]` arithmetic; the control `2 + 3 = 5` passed. Discount factors were built by repeated multiplication.

The complete deliverable and reproducible calculation model are saved as [model.md](</C:/Users/Dylan/AppData/Local/Temp/claude/C--Users-Dylan-projects-agent-targets/88a136bc-2e9e-444b-bb74-7be4b69f0a1c/scratchpad/head/runs/ADBE-20261029T235003Z-ed14/model.md>) and [model_calc.ps1](</C:/Users/Dylan/AppData/Local/Temp/claude/C--Users-Dylan-projects-agent-targets/88a136bc-2e9e-444b-bb74-7be4b69f0a1c/scratchpad/head/runs/ADBE-20261029T235003Z-ed14/model_calc.ps1>).

## Result

The probability-weighted scenario value is **$353.11 per diluted share**:

`0.25×506.99 + 0.45×357.25 + 0.18×296.51 + 0.115×106.37 + 0.005×0 = 353.11`

This is a probability-weighted value of five representative paths, not a statistical expectation or market-price comparison. Probabilities sum to exactly 1.000.

| ID | Outcome | Probability | PV P1–P10 | PV terminal | Excess assets | Unfloored equity | Equity after floor | Per share |
|---|---|---:|---:|---:|---:|---:|---:|---:|
| A | AI workflow leader | 25.0% | 82,396.0 | 111,377.8 | 3,799.0 | 197,572.8 | 197,572.8 | **506.99** |
| B | Professional utility | 45.0% | 66,116.7 | 69,303.2 | 3,799.0 | 139,218.9 | 139,218.9 | **357.25** |
| C | Enterprise rebalance | 18.0% | 55,844.1 | 55,907.8 | 3,799.0 | 115,550.9 | 115,550.9 | **296.51** |
| D | Ecosystem displacement | 11.5% | 26,679.5 | 10,975.5 | 3,799.0 | 41,454.0 | 41,454.0 | **106.37** |
| E | Financial failure | 0.5% | (8,487.1) | 0.0 | 3,799.0 | **(4,688.1)** | 0.0 | **0.00** |

No outcome or probability from Weigh changed. A–D use owner cash after interest, so debt principal is not subtracted again. E explicitly models the funding shortfall and zero common recovery.

## Primary evidence

Sources were retrieved 2026-10-29, most recently 20:38 CDT.

- **S1 — Adobe, [Form 10-Q for the quarter ended August 28, 2026](https://www.sec.gov/Archives/edgar/data/796343/000079634326000156/adbe-20260828.htm), filed September 22, 2026.** Balance sheet p. 3; income statement p. 4; cash flows p. 8; revenue/RPO pp. 10–11; acquisitions pp. 11–12 and 21; equity awards/EPS pp. 18 and 21; debt pp. 23–24; customer groups pp. 24–25; MD&A pp. 26–36; risks pp. 38–49.
- **S2 — Adobe, [Form 10-K for fiscal 2025](https://www.sec.gov/Archives/edgar/data/796343/000079634326000003/adbe-20251128.htm), filed January 15, 2026.** Business pp. 7–12; MD&A and segment tables pp. 33–36; statements pp. 47–51; Notes 10 and 12. Also discloses 53-week fiscal 2027.
- **S3 — Adobe, [Form 10-K for fiscal 2023](https://www.sec.gov/Archives/edgar/data/796343/000079634324000006/adbe-20231201.htm), filed January 17, 2024.** Income statement p. 53; cash flows p. 56; SBC p. 81. It supplies comparable 2021–2023 history. The [2024 10-K](https://www.sec.gov/Archives/edgar/data/796343/000079634325000004/adbe-20241129.htm) and [2022 10-K](https://www.sec.gov/Archives/edgar/data/796343/000079634323000007/adbe-20221202.htm) were also checked.
- **S4 — Adobe, [Q3 FY2026 earnings release, Exhibit 99.1](https://www.sec.gov/Archives/edgar/data/796343/000079634326000147/adbeex991q326.htm).** “Third Quarter FY2026 Financial Highlights,” “Customer Group Highlights,” and “Financial Targets.”
- **S5 — Adobe, [Q3 FY2026 prepared remarks](https://www.adobe.com/cc-shared/assets/investor-relations/pdfs/01906202/c6yetrerew.pdf).** pp. 3, 6–12 and 15–19.
- **S6 — Adobe, [Topaz Labs acquisition completion](https://blog.adobe.com/en/publish/2026/09/23/adobe-completes-acquisition-of-topaz-labs).** Opening paragraph and “Empowering creatives”; price comes from S1.
- **S7 — Federal Reserve, [Summary of Economic Projections, September 16, 2026](https://www.federalreserve.gov/monetarypolicy/fomcprojtabl20260916.htm).** Longer-run median real-GDP growth and PCE inflation.
- **S8 — CBO, [The Budget and Economic Outlook: 2026 to 2036](https://www.cbo.gov/publication/62105).** Economic projections through 2036.

No analyst estimate, price target, consensus, market quote, reverse DCF, or desired result entered the model.

## Period 1

P1 contains only receipts after 2026-10-29. A labeled timing judgment uses a 91-day Q4 FY2026 ending November 27: the remaining 29/91 of the $6,825m guidance midpoint contributes exactly **$2,175m**. The remaining forecast covers the following 336 days, including the relevant portion of 53-week FY2027.

| Outcome | P1 revenue | Q4 FY26 stub | Following 336 days | Implied annualized following rate |
|---|---:|---:|---:|---:|
| A | 29,200.0 | 2,175.0 | 27,025.0 | 29,357.5 |
| B | 28,550.0 | 2,175.0 | 26,375.0 | 28,651.4 |
| C | 28,000.0 | 2,175.0 | 25,825.0 | 28,053.9 |
| D | 26,700.0 | 2,175.0 | 24,525.0 | 26,641.7 |
| E | 26,800.0 | 2,175.0 | 24,625.0 | 26,750.4 |

The latest-quarter run rate excludes the $92m loss contingency and $70m goodwill impairment where relevant: adjusted Q3 operating margin is `(2,354 + 92 + 70) / 6,760 = 37.2189%`. The 10-Q gives capex and D&A only for nine months, so those run rates are the disclosed nine-month figures annualized.

| Outcome | Line | Outcome P1 | Guidance | Latest annualized run rate | P1 target/contract |
|---|---|---:|---|---:|---|
| A | Revenue | 29,200.0 | FY26 26,576–26,626; Q4 ×4 midpoint 27,300 | 27,040 | FY26 ARR growth 10.2%; RPO 22,160, 67% current |
| A | Operating margin | 35.0% | No GAAP guide | 37.22% | None |
| A | Capex | 292.0 | None | 240.0 | None |
| A | D&A | 876.0 | None | 776.0 | None |
| A | Tax | 22.5% | Q4 22.0%; FY26 22.5% | 22.49% | None |
| B | Revenue | 28,550.0 | Same | 27,040 | Same |
| B | Operating margin | 35.5% | None | 37.22% | None |
| B | Capex | 257.0 | None | 240.0 | None |
| B | D&A | 856.5 | None | 776.0 | None |
| B | Tax | 22.5% | Same | 22.49% | None |
| C | Revenue | 28,000.0 | Same | 27,040 | Same |
| C | Operating margin | 34.0% | None | 37.22% | None |
| C | Capex | 280.0 | None | 240.0 | None |
| C | D&A | 868.0 | None | 776.0 | None |
| C | Tax | 22.5% | Same | 22.49% | None |
| D | Revenue | 26,700.0 | Same | 27,040 | Same |
| D | Operating margin | 32.0% | None | 37.22% | None |
| D | Capex | 213.6 | None | 240.0 | None |
| D | D&A | 801.0 | None | 776.0 | None |
| D | Tax | 22.5% | Same | 22.49% | None |
| E | Revenue | 26,800.0 | Same | 27,040 | Same |
| E | Operating margin | 25.0% | None | 37.22% | None |
| E | Capex | 214.4 | None | 240.0 | None |
| E | D&A | 804.0 | None | 776.0 | None |
| E | Tax | 22.5% | Same | 22.49% | None |

A/B/C revenue is respectively 9.77%, 7.33% and 5.26% above FY2026 guidance because P1 ends eleven months after FY2026; none is over 10% from the Q3 annualized run rate. D’s and E’s margins are more than 10% below the adjusted run rate because D begins price/seat erosion and E includes pre-default disruption. A/C capex is 21.7%/16.7% above the nine-month proxy for AI capacity and integration; D/E cuts discretionary deployment. A/B/C D&A reflects the already-completed Semrush/Topaz asset base.

Cash between August 28 and the valuation date is not a future receipt. Because it is unfiled, estimated operating cash and repurchases are not added. The known $340m Topaz use is deducted from excess assets. Thereafter operating cash remains $1,500m; positive owner cash is distributable and negative owner cash is owner funding discounted at `r`.

## Historical anchors

| Fiscal year | Revenue | GAAP op margin | D&A/revenue | Capex/revenue | WC investment/revenue | SBC/revenue |
|---|---:|---:|---:|---:|---:|---:|
| 2021 | 15,785 | 36.76% | 4.99% | 2.20% | (1.85%) | 6.91% |
| 2022 | 17,606 | 34.64% | 4.86% | 2.51% | (1.91%) | 8.18% |
| 2023 | 19,409 | 34.26% | 4.49% | 1.85% | 1.83% | 8.85% |
| 2024 | 21,505 | 31.35% | 3.99% | 0.85% | (0.67%) | 8.52% |
| 2025 | 23,769 | 36.63% | 3.44% | 0.75% | (2.55%) | 8.17% |
| TTM Aug-2026 | 25,970 | 35.70% | 2.95% | 0.82% | (1.80%) | 7.97% |

FY2024 includes the $1bn Figma termination fee. Negative WC investment is a cash source. TTM owner cash is `7,284 + 766 − 214 − (−467) = 8,303`; SBC is not added back.

## Common mechanics

- Analytical TTM revenue is BPC 7,338; Creative 11,413; Enterprise/CX 6,450; Other 769. Adobe does not disclose audited Creative or enterprise/CX revenue separately, so that split is a judgment reconciled to 25,970.
- Segment revenue equals prior revenue × `(1 + price) × (1 + volume)`.
- Income equals revenue less cost of revenue, R&D and other operating expense, followed by $264m interest and cash tax.
- Owner cash equals `net income + D&A − capex − WC investment − other reinvestment`. Growth R&D remains inside net income and is not deducted twice. SBC remains an expense.
- Starting balances are NWC `(6,730)`, PP&E 1,870, other operating capital 16,050 and economic invested capital 11,190.
- Debt remains 6,363 and is refinanced. The $264m interest assumption equals 4.15% of debt. Even D has more than 10× P10 operating-income/interest coverage.
- No debt issuance/repayment, future acquisition, dividend or repurchase is a separate item. The existing portfolio includes completed Semrush and Topaz. If future growth requires further acquisitions, A–C owner cash is overstated. Shares receive no buyback accretion.

## A — AI workflow leader

| P/end | BPC | Creative | Enterprise | Other | Total/growth | BPC price/volume | Creative price/volume | Enterprise price/volume | AI share |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1/2027 | 8,250.0 | 12,500.0 | 7,650.0 | 800.0 | 29,200.0/12.4% | 4.0%/8.1% | 5.0%/4.3% | 3.0%/15.2% | 5.0% |
| 2/2028 | 9,322.5 | 14,000.0 | 8,797.5 | 800.0 | 32,920.0/12.7% | 4.0%/8.7% | 5.0%/6.7% | 3.0%/11.7% | 8.0% |
| 3/2029 | 10,441.2 | 15,540.0 | 10,029.2 | 792.0 | 36,802.4/11.8% | 4.0%/7.7% | 4.5%/6.2% | 3.0%/10.7% | 11.0% |
| 4/2030 | 11,589.7 | 17,094.0 | 11,232.6 | 784.1 | 40,700.5/10.6% | 4.0%/6.7% | 4.0%/5.8% | 3.0%/8.7% | 15.0% |
| 5/2031 | 12,748.7 | 18,632.5 | 12,468.2 | 776.2 | 44,625.6/9.6% | 3.5%/6.3% | 4.0%/4.8% | 3.0%/7.8% | 19.0% |
| 6/2032 | 13,768.6 | 19,936.7 | 13,590.4 | 768.5 | 48,064.2/7.7% | 3.0%/4.9% | 3.5%/3.4% | 3.0%/5.8% | 23.0% |
| 7/2033 | 14,732.4 | 21,132.9 | 14,677.6 | 760.8 | 51,303.7/6.7% | 3.0%/3.9% | 3.0%/2.9% | 2.5%/5.4% | 27.0% |
| 8/2034 | 15,616.3 | 22,189.6 | 15,705.0 | 753.2 | 54,264.2/5.8% | 2.5%/3.4% | 2.5%/2.4% | 2.5%/4.4% | 30.0% |
| 9/2035 | 16,397.2 | 23,077.2 | 16,647.3 | 745.7 | 56,867.3/4.8% | 2.5%/2.4% | 2.5%/1.5% | 2.5%/3.4% | 33.0% |
| 10/2036 | 17,053.1 | 23,769.5 | 17,479.7 | 738.2 | 59,040.4/3.8% | 2.5%/1.5% | 2.5%/0.5% | 2.5%/2.4% | 35.0% |

| P | Gross profit | R&D | Other op-ex | Op income/margin | Interest | Tax | Net income | D&A | Capex | WC inv. | Other reinv. | Owner cash/margin | SBC |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 25,754.4 | 5,548.0 | 9,986.4 | 10,220.0/35.0% | 264.0 | 2,240.1 | 7,715.9 | 876.0 | 292.0 | (716.0) | 0.0 | 9,015.9/30.9% | 2,336.0 |
| 2 | 28,969.6 | 6,419.4 | 10,699.0 | 11,851.2/36.0% | 264.0 | 2,607.1 | 8,980.1 | 987.6 | 362.1 | (948.6) | 0.0 | 10,554.2/32.1% | 2,666.5 |
| 3 | 32,459.7 | 7,176.5 | 11,666.3 | 13,616.9/37.0% | 264.0 | 3,004.4 | 10,348.5 | 1,067.3 | 441.6 | (916.4) | 0.0 | 11,890.5/32.3% | 3,017.8 |
| 4 | 36,019.9 | 7,733.1 | 12,820.6 | 15,466.2/38.0% | 264.0 | 3,496.5 | 11,705.7 | 1,139.6 | 529.1 | (864.1) | 322.1 | 12,858.2/31.6% | 3,337.4 |
| 5 | 39,627.6 | 8,255.7 | 13,967.8 | 17,404.0/39.0% | 264.0 | 3,942.2 | 13,197.8 | 1,204.9 | 624.8 | (892.0) | 1,492.5 | 13,177.5/29.5% | 3,570.1 |
| 6 | 42,777.1 | 8,651.6 | 15,140.2 | 18,985.4/39.5% | 264.0 | 4,305.9 | 14,415.4 | 1,249.7 | 672.9 | (756.6) | 1,445.6 | 14,303.2/29.8% | 3,749.0 |
| 7 | 45,711.6 | 8,978.2 | 16,468.5 | 20,265.0/39.5% | 264.0 | 4,600.2 | 15,400.8 | 1,282.6 | 718.3 | (694.3) | 1,696.1 | 14,963.3/29.2% | 3,847.8 |
| 8 | 48,403.6 | 9,496.2 | 17,581.6 | 21,325.8/39.3% | 264.0 | 4,844.2 | 16,217.6 | 1,356.6 | 759.7 | (613.8) | 2,098.2 | 15,330.2/28.3% | 3,907.0 |
| 9 | 50,782.5 | 9,951.8 | 18,652.5 | 22,178.3/39.0% | 264.0 | 5,040.3 | 16,874.0 | 1,364.8 | 796.1 | (516.2) | 1,369.2 | 16,589.7/29.2% | 3,980.7 |
| 10 | 52,782.2 | 10,332.1 | 19,542.4 | 22,907.7/38.8% | 264.0 | 5,208.0 | 17,435.6 | 1,417.0 | 826.6 | (521.5) | 1,143.0 | 17,404.5/29.5% | 4,014.8 |

| P | NWC | PP&E | Other operating capital | Economic IC | Debt | Operating cash | Cumulative owner cash |
|---|---:|---:|---:|---:|---:|---:|---:|
| 1 | (7,446.0) | 1,870.0 | 15,466.0 | 13,773.6 | 6,363.0 | 1,500.0 | 9,015.9 |
| 2 | (8,394.6) | 1,902.9 | 14,807.6 | 16,693.1 | 6,363.0 | 1,500.0 | 19,570.1 |
| 3 | (9,311.0) | 1,976.5 | 14,108.4 | 20,174.6 | 6,363.0 | 1,500.0 | 31,460.6 |
| 4 | (10,175.1) | 2,098.6 | 13,697.8 | 24,048.5 | 6,363.0 | 1,500.0 | 44,318.8 |
| 5 | (11,067.2) | 2,277.1 | 14,431.7 | 29,022.3 | 6,363.0 | 1,500.0 | 57,496.3 |
| 6 | (11,823.8) | 2,469.4 | 15,108.3 | 33,892.9 | 6,363.0 | 1,500.0 | 71,799.5 |
| 7 | (12,518.1) | 2,674.6 | 16,034.8 | 38,819.4 | 6,363.0 | 1,500.0 | 86,762.8 |
| 8 | (13,131.9) | 2,891.7 | 17,319.0 | 44,265.0 | 6,363.0 | 1,500.0 | 102,093.0 |
| 9 | (13,648.2) | 3,119.1 | 17,892.1 | 49,127.1 | 6,363.0 | 1,500.0 | 118,682.7 |
| 10 | (14,169.7) | 3,355.3 | 18,208.5 | 53,807.6 | 6,363.0 | 1,500.0 | 136,087.2 |

## B — Professional utility

| P/end | BPC | Creative | Enterprise | Other | Total/growth | BPC price/volume | Creative price/volume | Enterprise price/volume | AI share |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1/2027 | 8,000.0 | 12,250.0 | 7,500.0 | 800.0 | 28,550.0/9.9% | 4.0%/4.8% | 4.0%/3.2% | 3.0%/12.9% | 3.5% |
| 2/2028 | 8,720.0 | 13,230.0 | 8,250.0 | 792.0 | 30,992.0/8.6% | 4.0%/4.8% | 4.0%/3.8% | 3.0%/6.8% | 4.5% |
| 3/2029 | 9,417.6 | 14,156.1 | 8,992.5 | 784.1 | 33,350.3/7.6% | 4.0%/3.8% | 3.5%/3.4% | 3.0%/5.8% | 5.5% |
| 4/2030 | 10,076.8 | 15,005.5 | 9,711.9 | 776.2 | 35,570.4/6.7% | 3.5%/3.4% | 3.5%/2.4% | 3.0%/4.9% | 6.5% |
| 5/2031 | 10,681.4 | 15,755.7 | 10,391.7 | 768.5 | 37,597.4/5.7% | 3.5%/2.4% | 3.0%/1.9% | 3.0%/3.9% | 7.5% |
| 6/2032 | 11,215.5 | 16,386.0 | 11,015.2 | 760.8 | 39,377.5/4.7% | 3.0%/1.9% | 3.0%/1.0% | 2.5%/3.4% | 8.0% |
| 7/2033 | 11,664.1 | 16,877.5 | 11,566.0 | 753.2 | 40,860.9/3.8% | 3.0%/1.0% | 2.5%/0.5% | 2.5%/2.4% | 8.5% |
| 8/2034 | 12,072.4 | 17,299.5 | 12,028.6 | 745.7 | 42,146.2/3.1% | 2.5%/1.0% | 2.5%/0.0% | 2.5%/1.5% | 9.0% |
| 9/2035 | 12,434.6 | 17,645.5 | 12,449.6 | 738.2 | 43,267.9/2.7% | 2.5%/0.5% | 2.0%/0.0% | 2.5%/1.0% | 9.5% |
| 10/2036 | 12,807.6 | 17,998.4 | 12,823.1 | 730.8 | 44,359.9/2.5% | 2.5%/0.5% | 2.0%/0.0% | 2.5%/0.5% | 9.8% |

| P | Gross profit | R&D | Other op-ex | Op income/margin | Interest | Tax | Net income | D&A | Capex | WC inv. | Other reinv. | Owner cash/margin | SBC |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 25,266.8 | 5,281.8 | 9,849.8 | 10,135.3/35.5% | 264.0 | 2,221.0 | 7,650.2 | 856.5 | 257.0 | (550.3) | 0.0 | 8,800.0/30.8% | 2,284.0 |
| 2 | 27,396.9 | 5,733.5 | 10,661.2 | 11,002.2/35.5% | 264.0 | 2,416.1 | 8,322.1 | 898.8 | 309.9 | (560.7) | 0.0 | 9,471.6/30.6% | 2,479.4 |
| 3 | 29,448.3 | 6,003.1 | 11,605.9 | 11,839.3/35.5% | 264.0 | 2,604.5 | 8,970.9 | 933.8 | 366.9 | (496.6) | 0.0 | 10,034.4/30.1% | 2,634.7 |
| 4 | 31,373.1 | 6,402.7 | 12,449.7 | 12,520.8/35.2% | 264.0 | 2,819.1 | 9,437.7 | 960.4 | 391.3 | (448.3) | 0.0 | 10,455.2/29.4% | 2,774.5 |
| 5 | 33,085.7 | 6,767.5 | 13,159.1 | 13,159.1/35.0% | 264.0 | 2,965.9 | 9,929.2 | 977.5 | 451.2 | (387.9) | 0.0 | 10,843.4/28.8% | 2,895.0 |
| 6 | 34,573.5 | 7,009.2 | 13,979.0 | 13,585.2/34.5% | 264.0 | 3,063.9 | 10,257.4 | 984.4 | 472.5 | (316.2) | 0.0 | 11,085.5/28.2% | 2,992.7 |
| 7 | 35,794.1 | 7,150.7 | 14,750.8 | 13,892.7/34.0% | 264.0 | 3,134.6 | 10,494.1 | 1,021.5 | 490.3 | (234.9) | 0.0 | 11,260.2/27.6% | 3,064.6 |
| 8 | 36,835.7 | 7,291.3 | 15,425.5 | 14,119.0/33.5% | 264.0 | 3,186.6 | 10,668.3 | 1,011.5 | 505.8 | (179.5) | 0.0 | 11,353.5/26.9% | 3,118.8 |
| 9 | 37,729.6 | 7,442.1 | 16,009.1 | 14,278.4/33.0% | 264.0 | 3,223.3 | 10,791.1 | 1,038.4 | 519.2 | (133.8) | 0.0 | 11,444.1/26.4% | 3,158.6 |
| 10 | 38,593.1 | 7,541.2 | 16,635.0 | 14,417.0/32.5% | 264.0 | 3,255.2 | 10,897.8 | 1,064.6 | 532.3 | (164.6) | 0.0 | 11,594.7/26.1% | 3,193.9 |

| P | NWC | PP&E | Other operating capital | Economic IC | Debt | Operating cash | Cumulative owner cash |
|---|---:|---:|---:|---:|---:|---:|---:|
| 1 | (7,280.3) | 1,841.5 | 15,479.0 | 13,473.3 | 6,363.0 | 1,500.0 | 8,800.0 |
| 2 | (7,841.0) | 1,841.5 | 14,890.2 | 16,050.6 | 6,363.0 | 1,500.0 | 18,271.7 |
| 3 | (8,337.6) | 1,874.8 | 14,289.8 | 18,588.8 | 6,363.0 | 1,500.0 | 28,306.1 |
| 4 | (8,785.9) | 1,910.4 | 13,685.1 | 21,092.9 | 6,363.0 | 1,500.0 | 38,761.3 |
| 5 | (9,173.8) | 1,985.6 | 13,083.6 | 23,562.4 | 6,363.0 | 1,500.0 | 49,604.7 |
| 6 | (9,490.0) | 2,064.3 | 12,492.9 | 26,098.7 | 6,363.0 | 1,500.0 | 60,690.2 |
| 7 | (9,724.9) | 2,146.0 | 11,880.0 | 28,550.4 | 6,363.0 | 1,500.0 | 71,950.4 |
| 8 | (9,904.3) | 2,230.3 | 11,290.0 | 31,000.4 | 6,363.0 | 1,500.0 | 83,304.0 |
| 9 | (10,038.1) | 2,316.9 | 10,684.2 | 33,398.6 | 6,363.0 | 1,500.0 | 94,748.0 |
| 10 | (10,202.8) | 2,405.6 | 10,063.2 | 35,718.2 | 6,363.0 | 1,500.0 | 106,342.8 |

## C — Enterprise rebalance

| P/end | BPC | Creative | Enterprise | Other | Total/growth | BPC price/volume | Creative price/volume | Enterprise price/volume | AI share |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1/2027 | 8,100.0 | 11,400.0 | 7,700.0 | 800.0 | 28,000.0/7.8% | 4.0%/6.1% | 2.0%/(2.1%) | 3.0%/15.9% | 4.0% |
| 2/2028 | 8,829.0 | 11,286.0 | 8,778.0 | 792.0 | 29,685.0/6.0% | 4.0%/4.8% | 1.0%/(2.0%) | 3.0%/10.7% | 6.0% |
| 3/2029 | 9,535.3 | 11,173.1 | 9,919.1 | 784.1 | 31,411.7/5.8% | 4.0%/3.8% | 1.0%/(2.0%) | 3.0%/9.7% | 8.0% |
| 4/2030 | 10,202.8 | 11,061.4 | 11,010.2 | 776.2 | 33,050.7/5.2% | 3.5%/3.4% | 0.5%/(1.5%) | 3.0%/7.8% | 10.0% |
| 5/2031 | 10,815.0 | 10,895.5 | 12,111.3 | 768.5 | 34,590.2/4.7% | 3.5%/2.4% | 0.0%/(1.5%) | 3.0%/6.8% | 12.0% |
| 6/2032 | 11,355.7 | 10,732.1 | 13,080.2 | 760.8 | 35,928.7/3.9% | 3.0%/1.9% | 0.0%/(1.5%) | 3.0%/4.9% | 14.0% |
| 7/2033 | 11,809.9 | 10,624.7 | 13,995.8 | 753.2 | 37,183.6/3.5% | 3.0%/1.0% | (0.5%)/(0.5%) | 2.5%/4.4% | 16.0% |
| 8/2034 | 12,223.3 | 10,571.6 | 14,835.5 | 745.7 | 38,376.1/3.2% | 2.5%/1.0% | (0.5%)/0.0% | 2.5%/3.4% | 18.0% |
| 9/2035 | 12,590.0 | 10,571.6 | 15,577.3 | 738.2 | 39,477.1/2.9% | 2.5%/0.5% | (0.5%)/0.5% | 2.5%/2.4% | 20.0% |
| 10/2036 | 12,967.7 | 10,571.6 | 16,200.4 | 730.8 | 40,470.5/2.5% | 2.5%/0.5% | (0.5%)/0.5% | 2.5%/1.5% | 22.0% |

| P | Gross profit | R&D | Other op-ex | Op income/margin | Interest | Tax | Net income | D&A | Capex | WC inv. | Other reinv. | Owner cash/margin | SBC |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 24,640.0 | 5,180.0 | 9,940.0 | 9,520.0/34.0% | 264.0 | 2,082.6 | 7,173.4 | 868.0 | 280.0 | (130.0) | 0.0 | 7,891.4/28.2% | 2,296.0 |
| 2 | 25,974.4 | 5,491.7 | 10,538.2 | 9,944.5/33.5% | 264.0 | 2,178.1 | 7,502.4 | 890.6 | 326.5 | (264.4) | 0.0 | 8,330.8/28.1% | 2,463.9 |
| 3 | 27,328.2 | 5,811.2 | 11,151.1 | 10,365.9/33.0% | 264.0 | 2,272.9 | 7,828.9 | 910.9 | 376.9 | (257.3) | 0.0 | 8,620.3/27.4% | 2,607.2 |
| 4 | 28,588.8 | 5,949.1 | 11,898.2 | 10,741.5/32.5% | 264.0 | 2,409.8 | 8,067.7 | 925.4 | 429.7 | (219.9) | 0.0 | 8,783.3/26.6% | 2,710.2 |
| 5 | 29,747.6 | 6,226.2 | 12,452.5 | 11,068.9/32.0% | 264.0 | 2,485.1 | 8,319.7 | 933.9 | 449.7 | (181.1) | 0.0 | 8,985.1/26.0% | 2,767.2 |
| 6 | 30,719.1 | 6,395.3 | 13,006.2 | 11,317.5/31.5% | 264.0 | 2,542.3 | 8,511.2 | 934.1 | 467.1 | (121.5) | 0.0 | 9,099.8/25.3% | 2,802.4 |
| 7 | 31,606.1 | 6,507.1 | 13,572.0 | 11,526.9/31.0% | 264.0 | 2,590.5 | 8,672.5 | 966.8 | 483.4 | (90.2) | 0.0 | 9,246.0/24.9% | 2,863.1 |
| 8 | 32,427.8 | 6,639.1 | 14,084.0 | 11,704.7/30.5% | 264.0 | 2,631.4 | 8,809.3 | 959.4 | 498.9 | (64.5) | 0.0 | 9,334.3/24.3% | 2,916.6 |
| 9 | 33,160.8 | 6,790.1 | 14,527.6 | 11,843.1/30.0% | 264.0 | 2,663.2 | 8,915.9 | 986.9 | 513.2 | (33.8) | 0.0 | 9,423.5/23.9% | 2,960.8 |
| 10 | 33,792.9 | 6,880.0 | 14,974.1 | 11,938.8/29.5% | 264.0 | 2,685.2 | 8,989.6 | 1,011.8 | 526.1 | (1.3) | 0.0 | 9,476.5/23.4% | 3,035.3 |

| P | NWC | PP&E | Other operating capital | Economic IC | Debt | Operating cash | Cumulative owner cash |
|---|---:|---:|---:|---:|---:|---:|---:|
| 1 | (6,860.0) | 1,870.0 | 15,462.0 | 13,580.0 | 6,363.0 | 1,500.0 | 7,891.4 |
| 2 | (7,124.4) | 1,899.7 | 14,868.3 | 16,046.6 | 6,363.0 | 1,500.0 | 16,222.2 |
| 3 | (7,381.7) | 1,962.5 | 14,271.5 | 18,451.4 | 6,363.0 | 1,500.0 | 24,842.5 |
| 4 | (7,601.7) | 2,061.7 | 13,676.6 | 20,710.3 | 6,363.0 | 1,500.0 | 33,625.8 |
| 5 | (7,782.8) | 2,165.4 | 13,088.5 | 22,846.7 | 6,363.0 | 1,500.0 | 42,610.9 |
| 6 | (7,904.3) | 2,273.2 | 12,513.7 | 24,944.1 | 6,363.0 | 1,500.0 | 51,710.8 |
| 7 | (7,994.5) | 2,384.8 | 11,918.7 | 26,973.4 | 6,363.0 | 1,500.0 | 60,956.8 |
| 8 | (8,059.0) | 2,499.9 | 11,343.1 | 28,971.3 | 6,363.0 | 1,500.0 | 70,291.1 |
| 9 | (8,092.8) | 2,618.3 | 10,750.9 | 30,908.2 | 6,363.0 | 1,500.0 | 79,714.6 |
| 10 | (8,094.1) | 2,739.7 | 10,143.9 | 32,829.2 | 6,363.0 | 1,500.0 | 89,191.1 |

## D — Ecosystem displacement

| P/end | BPC | Creative | Enterprise | Other | Total/growth | BPC price/volume | Creative price/volume | Enterprise price/volume | AI share |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1/2027 | 7,600.0 | 11,200.0 | 7,100.0 | 800.0 | 26,700.0/2.8% | 2.0%/1.5% | 1.0%/(2.8%) | 2.0%/7.9% | 3.0% |
| 2/2028 | 7,752.0 | 11,200.0 | 7,313.0 | 776.0 | 27,041.0/1.3% | 1.0%/1.0% | 0.0%/0.0% | 1.0%/2.0% | 3.5% |
| 3/2029 | 7,752.0 | 10,864.0 | 7,313.0 | 745.0 | 26,674.0/(1.4%) | 0.0%/0.0% | (1.0%)/(2.0%) | 0.0%/0.0% | 4.0% |
| 4/2030 | 7,519.4 | 10,212.2 | 7,093.6 | 707.7 | 25,532.9/(4.3%) | (1.0%)/(2.0%) | (2.0%)/(4.1%) | (1.0%)/(2.0%) | 4.0% |
| 5/2031 | 7,218.7 | 9,497.3 | 6,738.9 | 665.2 | 24,120.1/(5.5%) | (1.0%)/(3.0%) | (2.0%)/(5.1%) | (1.0%)/(4.0%) | 3.5% |
| 6/2032 | 6,857.7 | 8,737.5 | 6,334.6 | 618.7 | 22,548.5/(6.5%) | (2.0%)/(3.1%) | (3.0%)/(5.2%) | (2.0%)/(4.1%) | 3.0% |
| 7/2033 | 6,446.3 | 8,038.5 | 5,891.2 | 569.2 | 20,945.1/(7.1%) | (2.0%)/(4.1%) | (3.0%)/(5.2%) | (2.0%)/(5.1%) | 2.5% |
| 8/2034 | 6,188.4 | 7,636.6 | 5,655.5 | 540.7 | 20,021.3/(4.4%) | (2.0%)/(2.0%) | (3.0%)/(2.1%) | (2.0%)/(2.0%) | 2.0% |
| 9/2035 | 6,064.6 | 7,407.5 | 5,542.4 | 524.5 | 19,539.1/(2.4%) | (2.0%)/0.0% | (3.0%)/0.0% | (2.0%)/0.0% | 1.5% |
| 10/2036 | 6,004.0 | 7,333.4 | 5,487.0 | 519.3 | 19,343.7/(1.0%) | (2.0%)/1.0% | (3.0%)/2.1% | (2.0%)/1.0% | 1.0% |

| P | Gross profit | R&D | Other op-ex | Op income/margin | Interest | Tax | Net income | D&A | Capex | WC inv. | Other reinv. | Owner cash/margin | SBC |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 23,362.5 | 4,806.0 | 10,012.5 | 8,544.0/32.0% | 264.0 | 1,863.0 | 6,417.0 | 801.0 | 213.6 | 55.0 | 0.0 | 6,949.4/26.0% | 2,136.0 |
| 2 | 22,984.9 | 4,867.4 | 10,275.6 | 7,841.9/29.0% | 264.0 | 1,705.0 | 5,872.9 | 811.2 | 216.3 | 455.6 | 0.0 | 6,012.2/22.2% | 2,163.3 |
| 3 | 21,872.6 | 4,534.6 | 10,669.6 | 6,668.5/25.0% | 264.0 | 1,441.0 | 4,963.5 | 773.5 | 213.4 | 617.9 | 0.0 | 4,905.7/18.4% | 2,000.5 |
| 4 | 20,426.3 | 4,085.3 | 10,723.8 | 5,617.2/22.0% | 264.0 | 1,231.2 | 4,122.0 | 714.9 | 178.7 | 750.3 | 0.0 | 3,907.9/15.3% | 1,787.3 |
| 5 | 18,813.7 | 3,618.0 | 10,371.7 | 4,824.0/20.0% | 264.0 | 1,048.8 | 3,511.2 | 651.2 | 168.8 | 509.6 | 0.0 | 3,484.0/14.4% | 1,567.8 |
| 6 | 17,136.9 | 3,156.8 | 9,695.9 | 4,284.2/19.0% | 264.0 | 924.7 | 3,095.6 | 563.7 | 135.3 | 508.4 | 0.0 | 3,015.6/13.4% | 1,352.9 |
| 7 | 15,499.4 | 2,722.9 | 9,006.4 | 3,770.1/18.0% | 264.0 | 806.4 | 2,699.7 | 502.7 | 125.7 | 377.3 | 0.0 | 2,699.4/12.9% | 1,152.0 |
| 8 | 14,415.3 | 2,402.6 | 8,609.1 | 3,403.6/17.0% | 264.0 | 722.1 | 2,417.5 | 460.5 | 100.1 | 252.5 | 0.0 | 2,525.3/12.6% | 1,001.1 |
| 9 | 13,677.3 | 2,149.3 | 8,304.1 | 3,223.9/16.5% | 264.0 | 680.8 | 2,279.2 | 429.9 | 97.7 | 174.8 | 0.0 | 2,436.5/12.5% | 879.3 |
| 10 | 13,153.7 | 1,934.4 | 8,124.3 | 3,095.0/16.0% | 264.0 | 651.1 | 2,179.9 | 386.9 | 96.7 | 127.0 | 0.0 | 2,343.0/12.1% | 773.7 |

| P | NWC | PP&E | Other operating capital | Economic IC | Debt | Operating cash | Cumulative owner cash |
|---|---:|---:|---:|---:|---:|---:|---:|
| 1 | (6,675.0) | 1,816.6 | 15,516.0 | 13,060.6 | 6,363.0 | 1,500.0 | 6,949.4 |
| 2 | (6,219.4) | 1,762.5 | 14,975.2 | 15,111.6 | 6,363.0 | 1,500.0 | 12,961.6 |
| 3 | (5,601.5) | 1,709.2 | 14,468.4 | 16,983.2 | 6,363.0 | 1,500.0 | 17,867.3 |
| 4 | (4,851.3) | 1,632.6 | 14,008.8 | 18,627.1 | 6,363.0 | 1,500.0 | 21,775.2 |
| 5 | (4,341.6) | 1,560.2 | 13,598.7 | 19,739.7 | 6,363.0 | 1,500.0 | 25,259.2 |
| 6 | (3,833.2) | 1,470.0 | 13,260.5 | 20,608.9 | 6,363.0 | 1,500.0 | 28,274.9 |
| 7 | (3,455.9) | 1,386.2 | 12,967.3 | 21,208.2 | 6,363.0 | 1,500.0 | 30,974.3 |
| 8 | (3,203.4) | 1,286.1 | 12,707.0 | 21,580.9 | 6,363.0 | 1,500.0 | 33,499.6 |
| 9 | (3,028.6) | 1,188.4 | 12,472.5 | 21,853.4 | 6,363.0 | 1,500.0 | 35,936.1 |
| 10 | (2,901.6) | 1,091.7 | 12,279.1 | 22,077.1 | 6,363.0 | 1,500.0 | 38,279.1 |

## E — Financial failure

Disruption begins in P1; revenue falls 25% in P2 and 55% in P3, and an uncured default/restructuring occurs at P3. Common recovery is **zero, judgment**: the funded shortfall exhausts excess assets and creditor priority leaves no supported common recovery. P4–P10 are absorbing zeros.

| P/end | Revenue | Op income/margin | Interest | Tax | Net income | D&A | Capex | WC inv. | Other reinv. | Owner cash/margin | Failure |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1/2027 | 26,800.0 | 6,700.0/25.0% | 264.0 | 1,448.1 | 4,987.9 | 804.0 | 214.4 | 566.0 | 0.0 | 5,011.5/18.7% | 0 |
| 2/2028 | 20,100.0 | (2,010.0)/(10.0%) | 264.0 | 0.0 | (2,274.0) | 804.0 | 100.5 | 4,154.0 | 0.0 | (5,724.5)/(28.5%) | 0 |
| 3/2029 | 9,045.0 | (9,045.0)/(100.0%) | 264.0 | 0.0 | (9,309.0) | 542.7 | 18.1 | 2,010.0 | 0.0 | (10,794.4)/(119.3%) | **1** |

Discounted P1–P3 owner flows are `(8,487.1)`; adding 3,799 excess assets gives `(4,688.1)` unfloored equity. The equity floor binds, producing **$0.00 per share**.

## Model findings versus Weigh

Explicit reinvestment causes three visible differences from Weigh’s non-defining bands:

- A’s P4/P5 owner-cash margins are 31.6%/29.5% versus 32%–35% because the model identifies 322/1,493 of other reinvestment. A also reaches 28.3% in P8 during the return fade.
- C ends at 23.4%, slightly below its 24% lower indication as enterprise mix releases less working capital.
- D’s P2 margin is 22.2%, below the 24%–29% early indication because deferred-revenue funding unwinds before the longer decline.

These are modeled cash-economics findings, not evidence invalidating the outcomes or probabilities.

## Terminal economics

Terminal owner cash is P11 cash, and terminal value at P10 is `OCF11 / (r − g)`. Terminal economic reinvestment funds P12 growth. The balance-sheet return check is `(NOPAT12 − NOPAT11) / (economic IC12 − economic IC11)`.

| ID | g | P11 revenue | Op margin | Net income | D&A | Capex | NWC/WC inv. | Growth R&D | Other reinv. | Total reinv./rate | `g/rate` | Balance RONIC | Owner cash | TV |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| A | 3.00% | 60,811.7 | 38.8% | 17,964.8 | 1,459.5 | 851.4 | (14,594.8)/(425.1) | 4,788.9 | 2,136.6 | 5,892.4/32.43% | **9.25%** | **9.25%** | 16,861.4 | 269,782.0 |
| B | 2.75% | 45,579.8 | 32.5% | 11,203.1 | 1,093.9 | 547.0 | (10,483.4)/(280.6) | 3,099.4 | 1,119.2 | 3,391.1/29.73% | **9.25%** | **9.25%** | 10,911.4 | 167,868.0 |
| C | 2.50% | 41,482.3 | 29.5% | 9,219.4 | 1,037.1 | 539.3 | (8,296.5)/(202.4) | 2,468.2 | 778.6 | 2,546.7/27.03% | **9.25%** | **9.25%** | 9,140.9 | 135,421.3 |
| D | 1.00% | 19,537.1 | 16.0% | 2,203.7 | 390.7 | 97.7 | (2,930.6)/(29.0) | 390.7 | 332.5 | 401.2/16.67% | **6.00%** | **6.00%** | 2,193.3 | 26,585.1 |
| E | 0% | — | — | — | — | — | — | — | — | — | — | — | 0 | 0 |

A–C terminal RONIC equals but never exceeds the 9.25% hurdle. D’s 6% is below it. This implements Research’s finding that no moat is structural beyond P10.

| ID | 8.25% | 9.25% | 10.25% | P5 ratios held through P10 |
|---|---:|---:|---:|---:|
| A | 604.87 | **506.99** | 436.17 | 586.22 |
| B | 417.90 | **357.25** | 312.58 | 400.35 |
| C | 344.39 | **296.51** | 260.86 | 329.12 |
| D | 115.77 | **106.37** | 98.86 | 112.25 |
| E | 0.00 | **0.00** | 0.00 | 0.00 |

The final column holds P5 segment growth, margins, D&A, capex, WC, R&D and SBC ratios through P10 before imposing steady-state `g`.

## Partition-rule tests

### A

| P | AI share | AI gate | Core 3y CAGR | Enterprise 3y CAGR | P4–P10 CAGR | OCF margin | A pass |
|---|---:|---:|---:|---:|---:|---:|---:|
| 1 | 5.0% | 0 | — | — | — | 30.9% | 0 |
| 2 | 8.0% | 0 | — | — | — | 32.1% | 0 |
| 3 | 11.0% | 0 | — | — | — | 32.3% | 0 |
| 4 | 15.0% | 1 | 11.4% | 13.7% | — | 31.6% | 0 |
| 5 | 19.0% | 1 | 10.4% | 12.3% | — | 29.5% | 0 |
| 6 | 23.0% | 1 | 9.1% | 10.7% | — | 29.8% | 0 |
| 7 | 27.0% | 1 | 7.7% | 9.3% | — | 29.2% | 0 |
| 8 | 30.0% | 1 | 6.4% | 8.0% | — | 28.3% | 0 |
| 9 | 33.0% | 1 | 5.4% | 7.0% | — | 29.2% | 0 |
| 10 | 35.0% | 1 | 4.4% | 6.0% | **6.4%** | **29.5%** | **1** |

### B

| P | AI share | AI gate | Creative erosion | P6–P10 contractions | A | C | D | B residual |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 3.5% | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| 2 | 4.5% | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| 3 | 5.5% | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| 4 | 6.5% | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| 5 | 7.5% | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| 6 | 8.0% | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| 7 | 8.5% | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| 8 | 9.0% | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| 9 | 9.5% | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| 10 | **9.8%** | 0 | 0 | 0 | 0 | 0 | 0 | **1** |

B’s P4–P10 CAGR is 3.7% and P10 owner-cash margin is 26.1%, so it cannot satisfy A.

### C

| P | Creative erosion count | Enterprise-faster count | Enterprise growth | P6–P10 contractions | OCF positive | C pass |
|---|---:|---:|---:|---:|---:|---:|
| 1 | 0 | 0 | 19.4% | 0 | 1 | 0 |
| 2 | 0 | 0 | 14.0% | 0 | 1 | 0 |
| 3 | 0 | 0 | 13.0% | 0 | 1 | 0 |
| 4 | 1 | 1 | 11.0% | 0 | 1 | 0 |
| 5 | 2 | 2 | 10.0% | 0 | 1 | 0 |
| 6 | 3 | 3 | 8.0% | 0 | 1 | 0 |
| 7 | 4 | 4 | 7.0% | 0 | 1 | 0 |
| 8 | 5 | 5 | 6.0% | 0 | 1 | 0 |
| 9 | 5 | 6 | 5.0% | 0 | 1 | 0 |
| 10 | **5** | **7** | **4.0%** | **0** | **1** | **1** |

C meets the AI gate but fails A because P4–P10 CAGR is 3.4%, P10 owner-cash margin is 23.4%, and Creative erodes persistently.

### D

| P | Substitution | Rolling-four declines | Both engines erode | OCF margin/below 22% twice | C offset | D pass |
|---|---:|---:|---:|---:|---:|---:|
| 1 | 1 | 0 | 0 | 26.0%/0 | 0 | 0 |
| 2 | 1 | 0 | 0 | 22.2%/0 | 0 | 0 |
| 3 | 1 | 0 | 0 | 18.4%/0 | 0 | 0 |
| 4 | 1 | 0 | 0 | 15.3%/1 | 0 | 0 |
| 5 | 1 | 0 | 1 | 14.4%/1 | 0 | 0 |
| 6 | 1 | 4 | 1 | 13.4%/1 | 0 | 0 |
| 7 | 1 | 4 | 1 | 12.9%/1 | 0 | 0 |
| 8 | 1 | 4 | 1 | 12.6%/1 | 0 | 0 |
| 9 | 1 | 4 | 1 | 12.5%/1 | 0 | 0 |
| 10 | **1** | **4** | **1** | **12.1%/1** | **0** | **1** |

### E

| P | Failure event | Absorbing E pass |
|---|---:|---:|
| 1 | 0 | 0 |
| 2 | 0 | 0 |
| 3 | **1** | **1** |
| 4–10 | 1 | 1 |

Every representative path passes its intended outcome and no competing final assignment.

## Assumption register

| Assumption | Value and outcomes | Evidence | Uncertainty |
|---|---|---|---|
| Timing | 29/91 Q4 stub, then 336 modeled days | S2 fiscal calendar; S4 guidance | Quarter-end judgment; no FY2027 guide |
| Revenue split | 7,338 BPC; 11,413 Creative; 6,450 enterprise; 769 other | S1/S2 | Creative/enterprise split not filed |
| Price/volume | Full paths above | S1/S4 group growth; S5 pricing and adoption | Seats and realized price not filed |
| Margins | A 35.0→38.8%; B 35.5→32.5%; C 34.0→29.5%; D 32.0→16.0% | History; S1 AI inference/hosting costs | Compute cost and competitive response |
| Tax | 22.5% P1–P3, 23% thereafter; no E loss benefit | S1/S4 | Geography, credits and law |
| Interest/debt | 264 interest; 6,363 debt refinanced | S1 debt note | Future spreads |
| D&A | A 3.0→2.4%; B 3.0→2.4%; C 3.1→2.5%; D 3.0→2.0% | 2021–TTM history | Intangible amortization |
| Capex | A 1.0→1.4%; B 0.9→1.2%; C 1.0→1.3%; D 0.8→0.5% | 2021–TTM history | Cloud capacity may be opex |
| Working capital | A −25.5→−24%; B −25.5→−23%; C −24.5→−20%; D −25→−15% | S1 and historical cash flows | Billing and deferred revenue |
| SBC | A 8.0→6.8%; B 8.0→7.2%; C 8.2→7.5%; D 8.0→4.0% | History and compensation notes | Hiring and share-price behavior |
| Growth R&D | A 70→45%; B 65→40%; C 60→35%; D 50→20% | R&D is expensed in S1/S2; fractions are judgments | Material economic-capital classification |
| Other reinvestment | A as scheduled; B–D zero during explicit years; terminal residual | No recurring filed line; judgment | Exact capitalization unobservable |
| Terminal growth | A 3%; B 2.75%; C 2.5%; D 1% | S7/S8 macro bounds | Inflation and maturity |
| Terminal RONIC | A–C 9.25%; D 6% | No structural moat | Economic reinvestment measurement |
| Failure | E default P3; zero recovery | Modeled shortfall and creditor priority | Actual recovery unknowable |
| Excess assets | `5,639 − 340 − 1,500 = 3,799` | S1/S6 | Post-August cash and repurchases |
| Shares | 389.7m constant | S1 cover and EPS note | No buyback accretion |
| Discount rate | `0.0505 + 0.0420 = 0.0925` | Research hurdle | ±100 bp shown |

## Change log

| Finding | ID | Probability before → after | Value before → after |
|---|---|---|---|
| First forward DCF; no probability change | A | 25.0% → 25.0% | Not set → $506.99 |
| First forward DCF; no probability change | B | 45.0% → 45.0% | Not set → $357.25 |
| First forward DCF; no probability change | C | 18.0% → 18.0% | Not set → $296.51 |
| First forward DCF; no probability change | D | 11.5% → 11.5% | Not set → $106.37 |
| Funding shortfall exhausts common equity | E | 0.5% → 0.5% | Not set → $0.00 |

## Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| A | AI workflow leader | 25.0% | **$506.99** |
| B | Professional utility | 45.0% | **$357.25** |
| C | Enterprise rebalance | 18.0% | **$296.51** |
| D | Ecosystem displacement | 11.5% | **$106.37** |
| E | Financial failure | 0.5% | **$0.00** |