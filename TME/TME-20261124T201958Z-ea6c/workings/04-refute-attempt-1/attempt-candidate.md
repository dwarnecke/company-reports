# Tencent Music Entertainment Group (NYSE: TME) — refute

**Corrected conclusion:** probability-weighted fair value is **USD15.63 per ADS**, versus USD15.61 in the model. Three reproduced calculation errors have a net **+$0.02 per ADS** effect. Probabilities are unchanged. ID4 is narrowed from a broad regulatory restructuring case to **ADS Severance**, matching the recovery valuation actually used.

**Valuation date:** November 24, 2026.  
**Units:** RMB millions unless stated; per-share values are USD per ADS. **S** = sourced, **D** = derived, **J** = judgment. The independent calculation is in [04-refute-recompute.ps1](/C:/Users/Dylan/projects/company-reports/TME/TME-20261124T201958Z-ea6c/workings/04-refute-recompute.ps1).

## Findings

### R1 — terminal reinvestment used NOPAT after NCI

The model multiplied period-11 operating NOPAT by `(1 − 2.8% NCI)` before applying `g/R`. That produced “common NOPAT,” but the specified formula requires period-11 **NOPAT**, followed separately by net income to common in owner cash flow. The departure is visible in [03-model-dcf.ps1, line 206](/C:/Users/Dylan/projects/company-reports/TME/TME-20261124T201958Z-ea6c/workings/03-model-dcf.ps1:206).

Correcting NOPAT before applying `g/R` increases required terminal investment:

| ID | Modeled NOPAT | Corrected NOPAT | Modeled net investment | Corrected net investment |
|---|---:|---:|---:|---:|
| ID1 | 15,719.1 | 16,171.9 | 3,274.8 | 3,369.2 |
| ID2 | 10,312.9 | 10,609.9 | 2,455.4 | 2,526.2 |
| ID3 | 4,902.4 | 5,043.6 | 1,313.6 | 1,351.4 |

The weighted effect is **−$0.03 per ADS**.

### R2 — `L` omitted non-controlling equity

The model calculated `L = 21,767 / (21,767 + 77,742) = 21.874403%`, using equity attributable to TME shareholders only. The consolidated capital supporting consolidated NOPAT also includes RMB2,839 million of non-controlling equity. Correctly:

`L = 21,767 / (21,767 + 77,742 + 2,839) = 21.267636%`.

The debt, attributable equity, NCI and total equity are reported in TME’s September 2026 balance sheet. [Tencent Music Entertainment Group, “Third Quarter 2026 Unaudited Financial Results,” pp. 9–10, November 17, 2026; retrieved November 24, 2026](https://www.sec.gov/Archives/edgar/data/1744676/000095010326017589/dp256931_ex9901.htm).

The weighted effect is **−$0.01 per ADS**.

### R3 — forecast operating-liability changes did not enter cash flow

The model classified RMB2,782 million of tax and lease balances as operating and forecast them as a constant percentage of revenue. It included their balances in the operating balance sheet, but omitted their annual changes from working-capital investment and owner cash flow. See [03-model-dcf.ps1, lines 165–178](/C:/Users/Dylan/projects/company-reports/TME/TME-20261124T201958Z-ea6c/workings/03-model-dcf.ps1:165).

That causes owner capital to absorb changes in forecast operating liabilities without a corresponding cash-flow source or use. I corrected working-capital investment to:

`Δ(WC assets − WC liabilities − other operating liabilities)`.

After correction, each period’s owner-capital change equals equity-funded net investment, while every balance sheet still balances exactly. The weighted effect is **+$0.06 per ADS**: positive in ID1 and ID2, where these liabilities grow, and negative in ID3, where they initially contract.

### R4 — the recovery outcome was broader than its valuation method

ID4 combined VIE failure, license changes, antitrust remedies and litigation injunctions, but valued all of them using liquidation-like asset recoveries. The actual 2021 music decision and 2026 Ximalaya decision imposed conduct remedies while allowing operations to continue; such remedies belong inside the going-concern cases. [SAMR, “Order Requiring Tencent to Terminate Exclusive Online-Music Copyright Practices,” decision and remedy paragraphs, July 24, 2021; retrieved November 24, 2026](https://www.samr.gov.cn/xw/zj/art/2023/art_7fe51000dd5c47d993d775b504621805.html); [SAMR, “Conditional Approval of Tencent’s Acquisition of Ximalaya,” §§V–VI, May 12, 2026; retrieved November 24, 2026](https://www.samr.gov.cn/fldys/tzgg/ftj/art/2026/art_30fb31d419864948b9accee437c1b226.html).

ID4 is therefore redefined as **ADS Severance**: a VIE, licensing or ownership event that prevents the Cayman issuer and its ADS holders from receiving the operating economics. This matches TME’s warning that ADS holders own the Cayman issuer rather than the VIEs and could lose the VIE benefits if contractual control fails. [Tencent Music, 2025 Form 20-F, “Our Corporate Structure” and transfer-of-funds discussion, pp. 1–8; retrieved November 24, 2026](https://www.sec.gov/Archives/edgar/data/1744676/000119312526160257/tme-20251231.htm).

The probability and recovery value remain unchanged; the correction removes ordinary conduct remedies from ID4.

## Corrections

### Baseline audit

The independently reconstructed trailing baseline agrees with research. No baseline copying error was reproduced.

| Line | Recalculation | Result | Classification |
|---|---|---:|---|
| Revenue | 32,902 − 24,261 + 25,769 | 34,410 | D |
| Core EBIT | (14,535 − 4,857) − (10,673 − 3,610) + (11,318 − 4,038) | 9,895 | D |
| Net income to common | 11,056 − 8,853 + 6,716 | 8,919 | D |
| D&A | 1,375 − 1,025 + 1,273 | 1,623 | D |
| Operating cash flow | 10,231 − 7,840 + 10,396 | 12,787 | D |
| Capex | 1,188 − estimated 9M25 898 + estimated 9M26 682 | ≈972 | D; acquisition/ROU contaminated |
| Working-capital investment | Sep-26 NWC (8,287) − Sep-25 NWC (5,714) | ≈(2,573) | D; Ximalaya contaminated |
| SBC expense | 669 − 519 + 552 | ≈702 | D |
| Purchased intangibles, included in capex | 883 − 641 + 357 | ≈599 | D |
| Net acquisition cash | At least the disclosed Ximalaya and other combination payments | ≥7,415 | S/D; full Q3 detail unavailable |
| Debt excluding leases | 5,855 + 5,878 + 10,034 | 21,767 | D |
| Diluted ADS proxy | Q3 diluted weighted average | 1,579.933851m | S; not point-in-time |

Income-statement, cash-flow and share inputs come from [Tencent Music, 2025 Form 20-F, F-4 and F-10 and Notes 12–16 and 28–29, filed April 17, 2026; retrieved November 24, 2026](https://www.sec.gov/Archives/edgar/data/1744676/000119312526160257/tme-20251231.htm) and [Tencent Music, Q3 2026 results, pp. 6–11; retrieved November 24, 2026](https://www.sec.gov/Archives/edgar/data/1744676/000095010326017589/dp256931_ex9901.htm). Ximalaya consideration and purchase accounting come from [Tencent Music, H1 2026 interim information, Note 25, F-25–F-26; retrieved November 24, 2026](https://www.sec.gov/Archives/edgar/data/1744676/000119312526378354/d18190dex991.htm).

### Constants and timing

- `r = 4.9200% + 4.4100% = 9.3300%`, unchanged. Treasury’s November 23, 2026 nominal 10-year par yield was 4.92%; Damodaran’s November 1 trailing-12-month adjusted-payout ERP was 4.41%. [U.S. Treasury, Daily Treasury Par Yield Curve Rates, 11/23/2026 row, 10-year column; retrieved November 24, 2026](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value=2026&type=daily_treasury_yield_curve); [Aswath Damodaran, “Equity Risk Premiums,” November 1, 2026 observation; retrieved November 24, 2026](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm?lfrom=202213444).
- `g = 2.50%`, unchanged J.
- FX remains RMB6.6770/USD, the Federal Reserve’s November 20 observation. [Federal Reserve H.10, Chinese-yuan series, 2026-11-20 row; retrieved November 24, 2026](https://www.federalreserve.gov/datadownload/Preview.aspx?pi=400&preview=H10%2FH10%2FRXI_N.B.CH&rel=H10).
- Excess assets remain **RMB70,212.5**: `51,492 cash/deposits + 2,759 equity-method investments + 18,608 FVOCI + 1,074 other investments − 1,720.5 operating cash − 2,000 remittance reserve`. Balance components are S/D; minimum cash and remittance reserve are J.
- Corrected `L = 21.267636%`.
- Probabilities sum exactly to 1.00.
- The decimal smoke test remains `100 / 1.10 = 90.909091`, using repeated multiplication.
- Period 1 correctly spans 37 days of estimated FY2026 and 328 days of FY2027. No timing error was found.

TME did not issue numerical Q4 guidance. Q3 music revenue was RMB7,682 million, up 10.2%, while social revenue was RMB1,259 million, down 15.7%; music growth included Ximalaya, merchandise and offline performances. [Tencent Music, Q3 2026 results, financial review and pp. 6–8; retrieved November 24, 2026](https://www.sec.gov/Archives/edgar/data/1744676/000095010326017589/dp256931_ex9901.htm). The model’s FY2026 estimates and resulting period-1 revenues remain reasonable judgments:

| ID | Period-1 music | Period-1 social | Total revenue | Core EBIT margin |
|---|---:|---:|---:|---:|
| ID1 | 32,636.9 | 4,796.5 | 37,433.4 | 27.0% |
| ID2 | 31,569.3 | 4,610.7 | 36,180.0 | 25.8% |
| ID3 | 29,701.0 | 4,239.2 | 33,940.2 | 23.0% |

September 30 cash, debt and shares remain unchanged through the valuation date because no later balance sheet was disclosed. TME’s official filing register showed the November 17 Q3 filing as the latest substantive filing through November 24. [Tencent Music SEC filing register; retrieved November 24, 2026](https://ir.tencentmusic.com/sec-filings?cat=3&year=2026).

### Corrected owner-cash-flow schedules

All figures below are D. “WC investment” now includes changes in the other liabilities the model classified as operating. Negative investment is a source of cash.

#### ID1 — Ecosystem Compounds

| P | Revenue | NI common | D&A | Capex | WC investment | Other reinvestment | Net borrowing | Owner CF | DF | PV |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 37,433.4 | 7,621.9 | 1,871.7 | 1,497.3 | (836.6) | 561.5 | (138.1) | 8,133.3 | 0.9147 | 7,439.2 |
| 2 | 40,409.3 | 8,436.5 | 1,980.1 | 1,616.4 | (977.8) | 606.1 | (156.4) | 9,015.5 | 0.8366 | 7,542.4 |
| 3 | 43,460.0 | 9,292.5 | 2,086.1 | 1,738.4 | (887.3) | 651.9 | (124.0) | 9,751.6 | 0.7652 | 7,462.0 |
| 4 | 46,504.0 | 10,170.7 | 2,185.7 | 1,813.7 | (885.3) | 651.1 | (128.9) | 10,648.1 | 0.6999 | 7,452.7 |
| 5 | 49,462.3 | 11,053.6 | 2,275.3 | 1,879.6 | (613.1) | 643.0 | (77.8) | 11,341.6 | 0.6402 | 7,260.7 |
| 6 | 52,218.0 | 11,910.9 | 2,349.8 | 1,932.1 | (526.6) | 626.6 | (67.6) | 12,161.0 | 0.5855 | 7,120.9 |
| 7 | 54,700.4 | 12,723.9 | 2,406.8 | 1,969.2 | (423.7) | 601.7 | (55.2) | 12,928.3 | 0.5356 | 6,924.1 |
| 8 | 57,074.5 | 13,530.1 | 2,454.2 | 1,997.6 | (654.9) | 570.7 | (115.0) | 13,955.9 | 0.4899 | 6,836.6 |
| 9 | 59,290.3 | 14,317.3 | 2,490.2 | 2,075.2 | (611.2) | 592.9 | (92.2) | 14,658.5 | 0.4481 | 6,568.0 |
| 10 | 61,319.5 | 14,827.1 | 2,514.1 | 2,146.2 | (866.4) | 613.2 | (132.1) | 15,316.1 | 0.4098 | 6,277.0 |

#### ID2 — Durable Utility

| P | Revenue | NI common | D&A | Capex | WC investment | Other reinvestment | Net borrowing | Owner CF | DF | PV |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 36,180.0 | 6,998.7 | 1,809.0 | 1,266.3 | (475.9) | 271.4 | (158.9) | 7,587.0 | 0.9147 | 6,939.5 |
| 2 | 37,613.1 | 7,361.5 | 1,843.0 | 1,316.5 | (337.3) | 282.1 | (123.7) | 7,819.6 | 0.8366 | 6,541.9 |
| 3 | 39,121.6 | 7,744.1 | 1,838.7 | 1,369.3 | (431.2) | 293.4 | (129.1) | 8,222.2 | 0.7652 | 6,291.7 |
| 4 | 40,657.8 | 8,104.7 | 1,829.6 | 1,382.4 | (235.8) | 284.6 | (84.7) | 8,418.4 | 0.6999 | 5,892.2 |
| 5 | 42,182.3 | 8,430.3 | 1,813.8 | 1,392.0 | (217.3) | 274.2 | (77.6) | 8,717.6 | 0.6402 | 5,580.8 |
| 6 | 43,662.9 | 8,711.1 | 1,790.2 | 1,397.2 | (190.1) | 262.0 | (68.3) | 8,963.9 | 0.5855 | 5,248.8 |
| 7 | 45,073.0 | 8,938.1 | 1,802.9 | 1,397.3 | (246.7) | 247.9 | (86.0) | 9,256.5 | 0.5356 | 4,957.6 |
| 8 | 46,441.0 | 9,152.2 | 1,811.2 | 1,393.2 | (273.6) | 232.2 | (97.7) | 9,513.9 | 0.4899 | 4,660.6 |
| 9 | 47,714.1 | 9,304.1 | 1,813.1 | 1,431.4 | (243.0) | 238.6 | (82.1) | 9,608.1 | 0.4481 | 4,305.1 |
| 10 | 48,906.9 | 9,551.5 | 1,858.5 | 1,467.2 | (168.0) | 244.5 | (66.9) | 9,799.3 | 0.4098 | 4,016.1 |

#### ID3 — Moat Erodes

| P | Revenue | NI common | D&A | Capex | WC investment | Other reinvestment | Net borrowing | Owner CF | DF | PV |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 33,940.2 | 5,765.8 | 1,697.0 | 1,018.2 | 508.3 | 84.9 | (18.2) | 5,833.2 | 0.9147 | 5,335.4 |
| 2 | 32,710.3 | 5,142.2 | 1,570.1 | 981.3 | 734.2 | 81.8 | 48.3 | 4,963.2 | 0.8366 | 4,152.3 |
| 3 | 31,695.7 | 4,581.4 | 1,458.0 | 919.2 | 586.7 | 63.4 | 23.7 | 4,493.9 | 0.7652 | 3,438.8 |
| 4 | 31,093.4 | 4,232.8 | 1,337.0 | 870.6 | 620.5 | 46.6 | 42.7 | 4,074.8 | 0.6999 | 2,852.0 |
| 5 | 30,865.1 | 4,072.3 | 1,234.6 | 833.4 | 518.0 | 30.9 | 31.4 | 3,956.1 | 0.6402 | 2,532.6 |
| 6 | 30,875.0 | 3,948.4 | 1,173.3 | 802.8 | 460.9 | 15.4 | 22.5 | 3,865.1 | 0.5855 | 2,263.2 |
| 7 | 31,084.0 | 3,978.2 | 1,119.0 | 777.1 | 422.2 | — | 17.1 | 3,915.0 | 0.5356 | 2,096.8 |
| 8 | 31,514.0 | 4,040.3 | 1,103.0 | 787.8 | 388.5 | — | 15.6 | 3,982.5 | 0.4899 | 1,950.9 |
| 9 | 32,132.2 | 4,129.7 | 1,124.6 | 803.3 | 370.2 | — | 10.4 | 4,091.2 | 0.4481 | 1,833.1 |
| 10 | 32,935.5 | 4,246.1 | 1,152.7 | 823.4 | 360.8 | — | 6.7 | 4,221.3 | 0.4098 | 1,730.0 |

### Terminal values and balance-sheet checks

| ID | P10 margin | `R` | P11 NOPAT | `g/R` | P11 investment | P11 owner CF | Terminal value | Explicit PV | Terminal PV | Equity value | USD/ADS |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| ID1 | 31.0% | 12.00% | 16,171.9 | 20.83% | 3,369.2 | 12,561.1 | 183,910.5 | 70,883.8 | 75,372.5 | 216,468.8 | 20.52 |
| ID2 | 25.5% | 10.50% | 10,609.9 | 23.81% | 2,526.2 | 7,815.8 | 114,432.9 | 54,434.3 | 46,898.3 | 171,545.2 | 16.26 |
| ID3 | 18.0% | 9.33% | 5,043.6 | 26.80% | 1,351.4 | 3,301.4 | 48,337.3 | 28,185.2 | 19,810.2 | 118,207.9 | 11.21 |

Equity values include RMB70,212.5 million of excess assets. All unfloored values are positive and therefore equal their floored values. Every operating balance sheet balances with an unrounded maximum error of **RMB0.000000**, and the corrected owner-capital roll reconciles to equity-funded net investment.

The explicit-to-terminal reinvestment transition remains abrupt. Corrected period-10 net investment is approximately RMB(621) million in ID1, RMB(315) million in ID2 and RMB32 million in ID3, versus positive period-11 investment above. This results from negative working capital and D&A exceeding capex. The terminal formula explicitly requires `g/R × NOPAT`; no primary evidence establishes a unique alternative fade path, so I did not invent one. The corrected ratios-held sensitivities quantify the explicit-period dependence.

### ID4 — ADS Severance recovery

The numerical recovery is unchanged:

| Component | Recovery |
|---|---:|
| Cash and deposits at 60.578556% weighted recovery | 31,193.1 |
| FVOCI investments at 90% | 16,747.2 |
| Equity-method and other investments at 60% | 2,299.8 |
| Less financial debt | (21,767.0) |
| Less wind-down costs J | (2,000.0) |
| Unfloored/floored equity recovery | 26,473.1 |
| USD per ADS | 2.51 |

The 60.58% rate applies 10% to VIE liquidity, 50% to WOFE liquidity and 90% to parent/other liquidity using the December 2025 entity-location schedule. The September 2026 filing does not update that location split. Recovery rates and costs remain judgments, not an enforceable liquidation waterfall. [Tencent Music, 2025 Form 20-F, VIE condensed balance sheets, pp. 5–8; retrieved November 24, 2026](https://www.sec.gov/Archives/edgar/data/1744676/000119312526160257/tme-20251231.htm).

### Outcome, moat and economics tests that did not justify changes

- **Outcome structure holds for ID1–ID3.** ID1 requires a new cross-format flywheel; ID2 requires only existing utility and Tencent integration; ID3 requires failure of customer captivity and scale. These are different causes, not higher and lower numerical tails. Ordinary recession, social decline, advertising weakness and concert variability remain conditions inside them.
- **No missing default case is supported.** September cash and deposits of RMB51,492 million exceeded RMB21,767 million of financial debt, and operating cash flow remained positive. Conventional financial default remains unsupported by current evidence. [Tencent Music, Q3 2026 results, pp. 3 and 9–11; retrieved November 24, 2026](https://www.sec.gov/Archives/edgar/data/1744676/000095010326017589/dp256931_ex9901.htm).
- **The moat gate for `R` holds.** TME’s Weixin, QQ, Tencent Video and Games integrations are presently in place and apply to the whole company, although Tencent’s control and ability to change terms are counter-evidence. [Tencent Music, 2025 Form 20-F, “Collaborations with Tencent Ecosystem,” pp. 73–75, and Tencent-control risk, Item 3.D; retrieved November 24, 2026](https://www.sec.gov/Archives/edgar/data/1744676/000119312526160257/tme-20251231.htm). ID1 credits the new pan-IP barrier only in the outcome where it becomes self-reinforcing; ID3 correctly sets `R=r`.
- **Broad catalog exclusivity is not credited.** Label agreements are generally non-exclusive and last one to three years; individual-artist exclusivity is time-boxed. [Tencent Music, 2025 Form 20-F, “Content Sourcing Arrangements,” pp. 72–74; retrieved November 24, 2026](https://www.sec.gov/Archives/edgar/data/1744676/000119312526160257/tme-20251231.htm).
- **Period-10 margins are not disproved.** ID2’s 25.5% is near Q3 core EBIT margin of 25.62%. ID1’s 31% is explicitly an outcome-dependent synergy judgment relative to TTM 28.76%, while ID3’s 18% lies between TME’s current margin and Spotify’s 13.5% Q3 margin. Spotify is an imperfect geographic and product comparable. [Spotify, Q3 2026 Update, financial summary pp. 3–6, October 22, 2026; retrieved November 24, 2026](https://www.sec.gov/Archives/edgar/data/1639920/000114036126040435/ef20084028_ex99-1.htm).
- **SBC treatment holds.** SBC remains inside operating expenses and is not added back; constant diluted shares are a required modeling convention.
- **The excess-asset amount cannot be more precisely corrected.** TME disclosed a maximum 10% PRC withholding rate, potentially 5% after treaty qualification, and RMB1,725 million of unrecognized tax on RMB17,247 million of undistributed 2025 profits. The September distribution base and permanently trapped amount are not disclosed. The model’s RMB2,000 million reserve is judgmental but not shown wrong. [Tencent Music, 2025 Form 20-F, “Transfer of Funds and Other Assets,” pp. 2–3; retrieved November 24, 2026](https://www.sec.gov/Archives/edgar/data/1744676/000119312526160257/tme-20251231.htm).
- **The share count remains a limitation, not a proved error.** The 1,579.9 million ADS count is a weighted average rather than a point-in-time fully diluted register. Q3 repurchases could lower the current count, while awards and acquisition shares could increase it; the missing register prevents a supported correction.
- **No post-valuation evidence exists to change the cases.** The valuation and retrieval dates are both November 24, 2026. TME’s latest substantive company release remained the November 17 Q3 result.

## Findings

| ID | Type | Finding and source | Disposition | Effect on weighted value |
|---|---|---|---|---:|
| R1 | Calculation error | Terminal reinvestment used NOPAT after the 2.8% NCI deduction instead of consolidated NOPAT; [model lines 206–209](/C:/Users/Dylan/projects/company-reports/TME/TME-20261124T201958Z-ea6c/workings/03-model-dcf.ps1:206). | Confirmed; applied | **−$0.03** |
| R2 | Calculation error | `L` omitted RMB2,839m of NCI equity; TME Q3 balance sheet pp. 9–10 and [model line 29](/C:/Users/Dylan/projects/company-reports/TME/TME-20261124T201958Z-ea6c/workings/03-model-dcf.ps1:29). | Confirmed; applied | **−$0.01** |
| R3 | Calculation error | Forecast tax/lease liabilities were classified as operating and rolled in the balance sheet but their changes were omitted from investment and owner cash flow; [model lines 165–178](/C:/Users/Dylan/projects/company-reports/TME/TME-20261124T201958Z-ea6c/workings/03-model-dcf.ps1:165). | Confirmed; applied | **+$0.06** |
| R4 | Assumption | ID4 mixed conduct remedies with ADS/VIE severance although only severance supports a recovery valuation; SAMR 2021 and 2026 decisions and TME 20-F pp. 1–8. | Confirmed; applied | **$0.00** |
| R5 | Assumption | ID1–ID3 might be numerical tails rather than separate causes; weigh outcome definitions and TME/SAMR evidence distinguish new moat, existing moat and moat failure. | Rejected | $0.00 |
| R6 | Assumption | `R>r` lacks a qualifying moat; TME 20-F pp. 73–75 establishes current Tencent integration, while ID1 credits the new barrier only when that outcome occurs. | Rejected | $0.00 |
| R7 | Assumption | Period-10 margins are unsupported; TME Q3 core margin, TTM core margin and Spotify Q3 margin provide benchmarks, with ID1 explicitly labeled judgment. | Rejected | $0.00 |
| R8 | Assumption | The explicit-to-terminal reinvestment step proves the fade wrong; the step exists, but negative working capital can release cash and no source establishes a unique replacement path. | Rejected | $0.00 |
| R9 | Assumption | Excess assets are demonstrably overstated by remittance tax; TME discloses 5%–10% rates but not the September taxable or trapped amount, and the model already reserves RMB2bn. | Rejected | $0.00 |
| R10 | Assumption | The diluted ADS proxy or ID4 recovery rates can be replaced with a sourced figure; neither a point-in-time fully diluted register nor an enforceable severance waterfall is disclosed. | Rejected | $0.00 |

## Workings

| Outcome | Modeled value | Your recomputed value |
|---|---:|---:|
| ID1 Ecosystem Compounds | $20.46 | **$20.52** |
| ID2 Durable Utility | $16.24 | **$16.26** |
| ID3 Moat Erodes | $11.24 | **$11.21** |
| ID4 ADS Severance | $2.51 | **$2.51** |
| Probability-weighted | $15.61 | **$15.63** |

## Sensitivities

USD per ADS. Rate sensitivities preserve each outcome’s modeled `R−r` spread; ID3 continues to use `R=r`.

| ID | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at the pre-fade year |
|---|---:|---:|---:|---:|
| ID1 | $22.72 | $18.84 | $20.16 | $19.55 |
| ID2 | $17.62 | $15.21 | $16.00 | $16.51 |
| ID3 | $11.76 | $10.76 | $11.03 | $11.81 |
| ID4 | N/A | N/A | N/A | N/A |

## Outcome table

| ID | Name | Probability | Per-share value | Resolved by |
|---|---|---:|---:|---|
| ID1 | Ecosystem Compounds | 0.25 | **$20.52** | FY2027–FY2028 evidence of organic subscription growth, Ximalaya cash generation and repeatable cross-format retention/economics |
| ID2 | Durable Utility | 0.50 | **$16.26** | FY2028 evidence that membership remains resilient while Ximalaya and pan-IP remain useful but non-transformative |
| ID3 | Moat Erodes | 0.20 | **$11.21** | FY2027–FY2028 evidence of organic share loss, weaker renewals or materially higher acquisition/content intensity |
| ID4 | ADS Severance | 0.05 | **$2.51** | A final VIE, license or ownership action that prevents the Cayman issuer from controlling or receiving the operating economics |
| **Probability-weighted** | — | **1.00** | **$15.63 per ADS** | — |

## Change log

| Finding | ID | Probability before → after | Value before → after |
|---|---|---:|---:|
| R1 | ID1 | 0.25 → 0.25 | $20.46 → $20.42 |
| R1 | ID2 | 0.50 → 0.50 | $16.24 → $16.21 |
| R1 | ID3 | 0.20 → 0.20 | $11.24 → $11.22 |
| R1 | Weighted | 1.00 → 1.00 | $15.61 → $15.58 |
| R2 | ID1 | 0.25 → 0.25 | $20.42 → $20.40 |
| R2 | ID2 | 0.50 → 0.50 | $16.21 → $16.20 |
| R2 | ID3 | 0.20 → 0.20 | $11.22 → $11.22 (−$0.005 before rounding) |
| R2 | Weighted | 1.00 → 1.00 | $15.58 → $15.57 |
| R3 | ID1 | 0.25 → 0.25 | $20.40 → $20.52 |
| R3 | ID2 | 0.50 → 0.50 | $16.20 → $16.26 |
| R3 | ID3 | 0.20 → 0.20 | $11.22 → $11.21 |
| R3 | Weighted | 1.00 → 1.00 | $15.57 → $15.63 |
| R4 | ID4 | 0.05 → 0.05 | $2.51 → $2.51; name and trigger narrowed to ADS Severance |