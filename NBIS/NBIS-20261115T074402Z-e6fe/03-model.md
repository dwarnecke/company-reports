**Constants —** `r = 0.0956 [D] = 0.0515` Treasury nominal 10-year par yield, observed **2026-11-13**, plus `0.0441` Damodaran monthly implied U.S. ERP, trailing 12-month adjusted payout, dated **2026-11-01**, with no intermediate rounding ([U.S. Treasury, Daily Treasury Par Yield Curve Rates, 11/13/2026 row, 10-year column](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value=2026&type=daily_treasury_yield_curve); [Damodaran, “Implied Equity Risk Premiums—United States,” 11/1/2026](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm)); valuation date **2026-11-15**; diluted shares **326.197152 million**; valuation-date excess assets **$7,135.8 million [D]**; `L = 72.9210451941% [D] = $14,190.8 million balance-sheet debt ÷ $19,460.5 million invested capital`; schedules are **USD millions except per-share values, MW, and $ millions/MW-year**.

`[S]` denotes sourced fact, `[D]` a reproduced calculation, and `[J]` a judgment. Every schedule cell is `[D]` from the registered assumptions. Sources were retrieved November 15, 2026, between 01:50 and 02:40 CST. The calculations, decimal-arithmetic test, assumptions and checks are reproduced in [03-model-dcf.ps1](<C:/Users/Dylan/projects/company-reports/NBIS/NBIS-20261115T074402Z-e6fe/workings/03-model-dcf.ps1>).

## Prominent contradiction with the Weigh stage

The completed schedules do **not** support the preliminary Weigh-stage post-build owner-cash margins:

- O1 reaches 6.69% in period 10 and 7.34% terminal, versus the prior 18%–24% judgment.
- O2 remains negative at (2.34%) in period 10 and (1.98%) terminal, versus 8%–14%.
- O3 ends at (4.82%) and (4.78%) terminal, within its prior −8% to +2% range.

The discrepancy is a reproduced modeling result, principally from five-year compute replacement, reversal of customer-prepayment working capital, and refinancing interest. The four causal outcomes and their probabilities remain unchanged as instructed.

Negative owner cash is treated as an owner contribution at `r`, with no increase in shares. SBC remains an expense and is not added back.

## Opening balances and valuation-date stub

The research TTM baseline was revenue $2,189.8, net income $124.5, D&A $1,021.0, capex $17,486.7 and working-capital investment $(4,172.1). Period 1 is built independently rather than extending that TTM growth rate.

September 30 invested capital is:

\[
14{,}190.8\ debt+12{,}299.2\ equity-7{,}029.5\ excess\ assets
=19{,}460.5.
\]

The September operating-balance decomposition is PP&E $19,341.9, operating NWC $(4,521.8), and other invested capital $4,640.4.

For October 1–November 15, 2026:

| Stub item | Amount |
|---|---:|
| Revenue | 519.0 |
| Adjusted EBITDA at 40% | 207.6 |
| SBC at 4% | (20.8) |
| D&A | (177.4) |
| Interest | (80.4) |
| Net income | **(71.0)** |
| Capex | (5,784.7) |
| Working-capital source | **6,015.3** |
| Other reinvestment: October 1 construction advance | (230.6) |
| Owner cash generated | **106.3** |

The working-capital source is a judgment based on management’s disclosure that Q3 customer prepayments exceeded 100% of associated deal capex. No Citi-facility draw is assumed because availability, but not a draw, was disclosed. The $106.3 owner cash increases excess assets from $7,029.5 to $7,135.8. Opening valuation-date PP&E is $24,949.2, NWC $(10,537.1), other invested capital $4,871.0, and invested capital $19,283.2. [Nebius Q3 interim statements, F-2–F-7 and Notes 4 and 12](https://www.sec.gov/Archives/edgar/data/1513845/000110465926126238/nbis-ex99d2.htm); [Q3 shareholder letter, pp. 14–17](https://www.sec.gov/Archives/edgar/data/1513845/000110465926126008/tm2629571d1_ex99-2.htm).

## O1 — Platform scale

Central drivers are average active capacity rising from 440 MW to 3,920 MW; infrastructure revenue/MW declining from $25.5 million to $18.4 million; platform revenue rising from $550 million to $45.0 billion; and adjusted EBITDA margin rising from 42% to 51%. Reported value is **$112.30/share**. With net borrowing set to zero, unfloored value is **$(51.89)/share**, so the reported sensitivity is **$0**.

### Period 1

| Metric | O1 outcome | Company guidance | Latest-quarter annualized, excluding one-off | Management target/contract evidence |
|---|---:|---:|---:|---|
| Revenue | **11,850.0** | 11,443.6 period bridge | 2,623.2 | FY2027 revenue $12,000–$13,000; $38,700 RPO |
| Adjusted EBITDA margin | **42.0%** | Approximately 40% FY2026 | 21.47% recurring-group sensitivity | FY2027 Q4 pre-tax break-even |
| Capex | **43,000.0** | 42,928.5 period bridge | 29,200.0 | FY2027 $40,000–$45,000 |
| D&A | **8,051.2** | Not given | 1,418.8 | Five-year compute life |
| Cash tax | **0** | Not given | Q3 tax benefit; not annualizable | Dutch statutory rate 25.8%; NOLs available |

### Segment drivers and income statement

| End date | Avg MW | $/MW | Infrastructure revenue | Platform revenue | Other revenue | Revenue | Growth | Adj. EBITDA % | SBC | D&A | EBIT | Interest | Tax | Net income common |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 2027-11-15 | 440 | 25.5 | 11,220.0 | 550.0 | 80.0 | 11,850.0 | — | 42.0% | 474.0 | 8,051.2 | (3,548.2) | 638.6 | 0 | (4,186.8) |
| 2028-11-15 | 900 | 25.0 | 22,500.0 | 1,800.0 | 100.0 | 24,400.0 | 105.91% | 46.0% | 854.0 | 15,937.9 | (5,567.9) | 1,733.7 | 0 | (7,301.5) |
| 2029-11-15 | 1,500 | 24.0 | 36,000.0 | 4,500.0 | 130.0 | 40,630.0 | 66.52% | 49.0% | 1,218.9 | 23,997.9 | (5,308.1) | 2,966.9 | 0 | (8,275.0) |
| 2030-11-15 | 2,100 | 23.0 | 48,300.0 | 8,500.0 | 170.0 | 56,970.0 | 40.22% | 51.0% | 1,538.2 | 31,537.9 | (4,021.4) | 3,881.5 | 0 | (7,902.8) |
| 2031-11-15 | 2,700 | 22.0 | 59,400.0 | 14,000.0 | 220.0 | 73,620.0 | 29.23% | 52.0% | 1,840.5 | 38,471.2 | (2,029.3) | 4,494.0 | 0 | (6,523.3) |
| 2032-11-15 | 3,150 | 21.0 | 66,150.0 | 20,000.0 | 280.0 | 86,430.0 | 17.40% | 52.0% | 1,987.9 | 37,452.7 | 5,503.1 | 4,975.0 | 136.2 | 391.8 |
| 2033-11-15 | 3,450 | 20.0 | 69,000.0 | 27,000.0 | 350.0 | 96,350.0 | 11.48% | 52.0% | 2,023.4 | 36,586.0 | 11,492.7 | 5,278.3 | 1,603.3 | 4,611.0 |
| 2034-11-15 | 3,650 | 19.2 | 70,080.0 | 34,000.0 | 430.0 | 104,510.0 | 8.47% | 52.0% | 2,090.2 | 35,906.0 | 16,349.0 | 5,659.1 | 2,758.0 | 7,931.9 |
| 2035-11-15 | 3,800 | 18.7 | 71,060.0 | 40,000.0 | 520.0 | 111,580.0 | 6.76% | 51.5% | 2,120.0 | 36,052.7 | 19,291.0 | 6,089.1 | 3,406.1 | 9,795.8 |
| 2036-11-15 | 3,920 | 18.4 | 72,128.0 | 45,000.0 | 620.0 | 117,748.0 | 5.53% | 51.0% | 2,119.5 | 37,236.0 | 20,696.0 | 6,512.5 | 3,659.3 | 10,524.2 |

### Owner-cash bridge

The signed working-capital column is the policy’s `− working-capital investment`: a positive number is a source and a negative number a use.

| End date | Net income | +D&A | −Capex | −WC investment | −Other reinvestment | +Net borrowing | Owner cash | Margin |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
| 2027-11-15 | (4,186.8) | 8,051.2 | (43,000.0) | 9,480.0 | (355.5) | 18,831.4 | **(11,179.7)** | (94.34%) |
| 2028-11-15 | (7,301.5) | 15,937.9 | (48,000.0) | 7,320.0 | (732.0) | 18,576.0 | **(14,199.7)** | (58.20%) |
| 2029-11-15 | (8,275.0) | 23,997.9 | (45,000.0) | 4,063.0 | (1,015.8) | 13,092.9 | **(13,137.0)** | (32.33%) |
| 2030-11-15 | (7,902.8) | 31,537.9 | (42,000.0) | 1,709.1 | (1,139.4) | 7,213.7 | **(10,581.6)** | (18.57%) |
| 2031-11-15 | (6,523.3) | 38,471.2 | (38,000.0) | (7,362.0) | (1,104.3) | 5,830.1 | **(8,688.3)** | (11.80%) |
| 2032-11-15 | 391.8 | 37,452.7 | (36,000.0) | (6,914.4) | (1,037.2) | 4,739.1 | **(1,368.0)** | (1.58%) |
| 2033-11-15 | 4,611.0 | 36,586.0 | (38,000.0) | (5,781.0) | (963.5) | 5,949.3 | **2,401.8** | 2.49% |
| 2034-11-15 | 7,931.9 | 35,906.0 | (40,000.0) | (4,180.4) | (940.6) | 6,719.7 | **5,436.6** | 5.20% |
| 2035-11-15 | 9,795.8 | 36,052.7 | (42,000.0) | (2,231.6) | (892.6) | 6,615.1 | **7,339.3** | 6.58% |
| 2036-11-15 | 10,524.2 | 37,236.0 | (45,500.0) | (588.7) | (942.0) | 7,142.4 | **7,871.9** | 6.69% |

### Operating balance sheet and discounting

| End date | PP&E | NWC | Other invested | Invested capital | Debt | Debt/IC | PV owner cash |
|---|---:|---:|---:|---:|---:|---:|---:|
| 2027-11-15 | 59,898.0 | (20,017.1) | 5,226.5 | 45,107.5 | 33,022.2 | 73.21% | (10,204.2) |
| 2028-11-15 | 91,960.1 | (27,337.1) | 5,958.5 | 70,581.6 | 51,598.2 | 73.10% | (11,829.7) |
| 2029-11-15 | 112,962.3 | (31,400.1) | 6,974.3 | 88,536.5 | 64,691.1 | 73.07% | (9,989.4) |
| 2030-11-15 | 123,424.4 | (33,109.2) | 8,113.7 | 98,428.9 | 71,904.7 | 73.05% | (7,344.2) |
| 2031-11-15 | 122,953.2 | (25,747.2) | 9,218.0 | 106,424.0 | 77,734.8 | 73.04% | (5,504.0) |
| 2032-11-15 | 121,500.6 | (18,832.8) | 10,255.1 | 112,922.9 | 82,473.9 | 73.04% | (791.0) |
| 2033-11-15 | 122,914.6 | (13,051.8) | 11,218.6 | 121,081.4 | 88,423.2 | 73.03% | 1,267.6 |
| 2034-11-15 | 127,008.6 | (8,871.4) | 12,159.2 | 130,296.4 | 95,142.9 | 73.02% | 2,618.9 |
| 2035-11-15 | 132,955.9 | (6,639.8) | 13,051.8 | 139,368.0 | 101,757.9 | 73.01% | 3,226.9 |
| 2036-11-15 | 141,219.9 | (6,051.0) | 13,993.8 | 149,162.8 | 108,900.4 | 73.01% | 3,159.1 |

Terminal revenue is $122,457.9; adjusted EBITDA margin 51.0%; D&A $38,725.4; capex $43,815.8; working-capital investment $612.3; other reinvestment $979.7; and net investment $6,682.3. Terminal owner cash is $8,989.8, or 7.34%.

Explicit owner-cash PV is $(35,390.1), terminal PV $64,886.2, and excess assets $7,135.8, producing equity value $36,632.0 or **$112.30/share**.

## O2 — Contracted build

Average capacity grows from 430 MW to 2,925 MW, while infrastructure revenue/MW falls from $25.2 million to $16.3 million. Platform revenue remains only $3.5 billion in period 10. Adjusted EBITDA reaches 43%, but depreciation and interest prevent common earnings. Unfloored value is **$(212.18)/share**; the equity floor produces **$0**. With net borrowing set to zero, unfloored value is **$(253.83)/share**, also reported at $0.

### Period 1

| Metric | O2 outcome | Company guidance | Latest-quarter annualized, excluding one-off | Management target/contract evidence |
|---|---:|---:|---:|---|
| Revenue | **11,366.0** | 11,443.6 | 2,623.2 | FY2027 $12,000–$13,000; Microsoft/Meta delivery |
| Adjusted EBITDA margin | **40.0%** | Approximately 40% FY2026 | 21.47% | FY2027 Q4 pre-tax break-even |
| Capex | **42,500.0** | 42,928.5 | 29,200.0 | FY2027 $40,000–$45,000 |
| D&A | **8,007.9** | Not given | 1,418.8 | Five-year compute life |
| Cash tax | **0** | Not given | Q3 benefit; not annualizable | 25.8% statutory rate and NOLs |

### Segment drivers and income statement

| End date | Avg MW | $/MW | Infrastructure revenue | Platform revenue | Other revenue | Revenue | Growth | Adj. EBITDA % | SBC | D&A | EBIT | Interest | Tax | Net income common |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 2027-11-15 | 430 | 25.2 | 10,836.0 | 450.0 | 80.0 | 11,366.0 | — | 40.0% | 454.6 | 8,007.9 | (3,916.1) | 638.6 | 0 | (4,554.7) |
| 2028-11-15 | 850 | 24.5 | 20,825.0 | 800.0 | 90.0 | 21,715.0 | 91.05% | 43.0% | 760.0 | 15,504.5 | (6,927.1) | 1,750.0 | 0 | (8,677.1) |
| 2029-11-15 | 1,350 | 23.5 | 31,725.0 | 1,200.0 | 100.0 | 33,025.0 | 52.08% | 45.0% | 990.8 | 22,611.2 | (8,740.7) | 2,947.6 | 0 | (11,688.3) |
| 2030-11-15 | 1,800 | 22.0 | 39,600.0 | 1,600.0 | 110.0 | 41,310.0 | 25.09% | 46.0% | 1,156.7 | 28,504.5 | (10,658.6) | 3,698.5 | 0 | (14,357.1) |
| 2031-11-15 | 2,200 | 20.5 | 45,100.0 | 2,000.0 | 120.0 | 47,220.0 | 14.31% | 46.0% | 1,227.7 | 33,184.5 | (12,691.0) | 3,943.4 | 0 | (16,634.4) |
| 2032-11-15 | 2,450 | 19.0 | 46,550.0 | 2,300.0 | 130.0 | 48,980.0 | 3.73% | 45.0% | 1,175.5 | 29,432.7 | (8,567.2) | 3,962.0 | 0 | (12,529.1) |
| 2033-11-15 | 2,600 | 18.0 | 46,800.0 | 2,600.0 | 140.0 | 49,540.0 | 1.14% | 44.0% | 1,089.9 | 25,546.0 | (4,838.3) | 3,721.0 | 0 | (8,559.3) |
| 2034-11-15 | 2,725 | 17.3 | 47,142.5 | 2,900.0 | 150.0 | 50,192.5 | 1.32% | 43.5% | 1,003.9 | 21,932.7 | (1,102.8) | 3,523.3 | 0 | (4,626.1) |
| 2035-11-15 | 2,825 | 16.7 | 47,177.5 | 3,200.0 | 160.0 | 50,537.5 | 0.69% | 43.0% | 960.2 | 19,569.3 | 1,201.6 | 3,447.7 | 0 | (2,246.1) |
| 2036-11-15 | 2,925 | 16.3 | 47,677.5 | 3,500.0 | 170.0 | 51,347.5 | 1.60% | 43.0% | 924.3 | 18,508.0 | 2,647.2 | 3,551.1 | 0 | (903.9) |

### Owner-cash bridge

| End date | Net income | +D&A | −Capex | −WC investment | −Other reinvestment | +Net borrowing | Owner cash | Margin |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
| 2027-11-15 | (4,554.7) | 8,007.9 | (42,500.0) | 8,524.5 | (284.2) | 19,143.1 | **(11,663.4)** | (102.62%) |
| 2028-11-15 | (8,677.1) | 15,504.5 | (44,000.0) | 4,343.0 | (434.3) | 17,928.9 | **(15,335.0)** | (70.62%) |
| 2029-11-15 | (11,688.3) | 22,611.2 | (38,000.0) | 1,651.3 | (495.4) | 10,378.8 | **(15,542.4)** | (47.06%) |
| 2030-11-15 | (14,357.1) | 28,504.5 | (30,000.0) | 0 | (495.7) | 1,452.0 | **(14,896.3)** | (36.06%) |
| 2031-11-15 | (16,634.4) | 33,184.5 | (24,000.0) | (7,083.0) | (472.2) | (1,188.1) | **(16,193.2)** | (34.29%) |
| 2032-11-15 | (12,529.1) | 29,432.7 | (18,000.0) | (5,877.6) | (391.8) | (3,765.1) | **(11,131.0)** | (22.73%) |
| 2033-11-15 | (8,559.3) | 25,546.0 | (17,000.0) | (3,963.2) | (346.8) | (3,088.9) | **(7,412.2)** | (14.96%) |
| 2034-11-15 | (4,626.1) | 21,932.7 | (17,000.0) | (3,011.6) | (301.2) | (1,181.3) | **(4,187.4)** | (8.34%) |
| 2035-11-15 | (2,246.1) | 19,569.3 | (18,500.0) | (3,032.3) | (252.7) | 1,615.6 | **(2,846.1)** | (5.63%) |
| 2036-11-15 | (903.9) | 18,508.0 | (19,100.0) | (256.7) | (256.7) | 806.1 | **(1,203.3)** | (2.34%) |

### Operating balance sheet and discounting

| End date | PP&E | NWC | Other invested | Invested capital | Debt | Debt/IC | PV owner cash |
|---|---:|---:|---:|---:|---:|---:|---:|
| 2027-11-15 | 59,441.3 | (19,061.6) | 5,155.2 | 45,534.9 | 33,333.9 | 73.21% | (10,645.7) |
| 2028-11-15 | 87,936.8 | (23,404.6) | 5,589.5 | 70,121.7 | 51,262.8 | 73.11% | (12,775.5) |
| 2029-11-15 | 103,325.6 | (25,055.8) | 6,084.8 | 84,354.6 | 61,641.6 | 73.07% | (11,818.5) |
| 2030-11-15 | 104,821.1 | (25,055.8) | 6,580.5 | 86,345.8 | 63,093.6 | 73.07% | (10,338.8) |
| 2031-11-15 | 95,636.6 | (17,972.8) | 7,052.7 | 84,716.5 | 61,905.5 | 73.07% | (10,258.2) |
| 2032-11-15 | 84,203.9 | (12,095.2) | 7,444.6 | 79,553.3 | 58,140.4 | 73.08% | (6,436.1) |
| 2033-11-15 | 75,657.9 | (8,132.0) | 7,791.4 | 75,317.3 | 55,051.5 | 73.09% | (3,911.9) |
| 2034-11-15 | 70,725.3 | (5,120.5) | 8,092.5 | 73,697.3 | 53,870.2 | 73.10% | (2,017.1) |
| 2035-11-15 | 69,655.9 | (2,088.2) | 8,345.2 | 75,912.9 | 55,485.8 | 73.09% | (1,251.3) |
| 2036-11-15 | 70,247.9 | (1,831.5) | 8,601.9 | 77,018.4 | 56,292.0 | 73.09% | (482.9) |

Terminal revenue is $52,887.9; adjusted EBITDA margin 43%; D&A $19,063.2; capex $19,169.2; working-capital investment $264.4; other reinvestment $264.4; and net investment $634.9. Terminal owner cash is $(1,048.0), or (1.98%).

Explicit PV is $(69,936.0), terminal PV $(6,411.2), and excess assets $7,135.8. Unfloored equity is **$(69,211.4), or $(212.18)/share**; reported value is **$0**.

## O3 — Capacity trap

Average capacity reaches 2,100 MW, but infrastructure revenue/MW falls from $23.5 million to $15.7 million. Platform revenue stalls at $1.0 billion. Adjusted EBITDA recovers to 27%, but five-year compute replacement, working-capital reversal and interest leave negative owner cash. Unfloored value is **$(213.05)/share**; reported value is **$0**. Zero-borrow unfloored value is **$(229.38)/share**, also reported at $0.

### Period 1

| Metric | O3 outcome | Company guidance | Latest-quarter annualized, excluding one-off | Management target/contract evidence |
|---|---:|---:|---:|---|
| Revenue | **9,720.0** | 11,443.6 | 2,623.2 | FY2027 $12,000–$13,000, conditional on delivery |
| Adjusted EBITDA margin | **28.0%** | Approximately 40% FY2026 | 21.47% | Q4 pre-tax break-even not achieved on this path |
| Capex | **35,000.0** | 42,928.5 | 29,200.0 | Below $40,000–$45,000 because construction is curtailed |
| D&A | **7,357.9** | Not given | 1,418.8 | Five-year compute life |
| Cash tax | **0** | Not given | Q3 benefit; not annualizable | NOLs and forecast losses |

### Segment drivers and income statement

| End date | Avg MW | $/MW | Infrastructure revenue | Platform revenue | Other revenue | Revenue | Growth | Adj. EBITDA % | SBC | D&A | EBIT | Interest | Tax | Net income common |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 2027-11-15 | 400 | 23.5 | 9,400.0 | 250.0 | 70.0 | 9,720.0 | — | 28.0% | 486.0 | 7,357.9 | (5,122.3) | 638.6 | 0 | (5,760.8) |
| 2028-11-15 | 800 | 23.0 | 18,400.0 | 450.0 | 90.0 | 18,940.0 | 94.86% | 30.0% | 852.3 | 13,164.5 | (8,334.8) | 1,475.8 | 0 | (9,810.6) |
| 2029-11-15 | 1,300 | 22.0 | 28,600.0 | 700.0 | 90.0 | 29,390.0 | 55.17% | 30.0% | 1,175.6 | 18,104.5 | (10,463.1) | 2,183.7 | 0 | (12,646.9) |
| 2030-11-15 | 1,700 | 20.5 | 34,850.0 | 900.0 | 90.0 | 35,840.0 | 21.95% | 28.0% | 1,254.4 | 21,831.2 | (13,050.4) | 2,477.5 | 0 | (15,527.9) |
| 2031-11-15 | 1,900 | 19.0 | 36,100.0 | 1,000.0 | 100.0 | 37,200.0 | 3.79% | 26.0% | 1,190.4 | 24,431.2 | (15,949.6) | 2,402.9 | 0 | (18,352.5) |
| 2032-11-15 | 2,000 | 17.5 | 35,000.0 | 1,000.0 | 100.0 | 36,100.0 | (2.96%) | 25.0% | 1,083.0 | 19,199.3 | (11,257.3) | 2,288.4 | 0 | (13,545.7) |
| 2033-11-15 | 2,000 | 16.5 | 33,000.0 | 1,000.0 | 100.0 | 34,100.0 | (5.54%) | 25.0% | 954.8 | 14,879.3 | (7,309.1) | 2,029.5 | 0 | (9,338.7) |
| 2034-11-15 | 2,000 | 16.0 | 32,000.0 | 1,000.0 | 100.0 | 33,100.0 | (2.93%) | 26.0% | 860.6 | 11,446.0 | (3,700.6) | 1,885.7 | 0 | (5,586.3) |
| 2035-11-15 | 2,050 | 15.8 | 32,390.0 | 1,000.0 | 110.0 | 33,500.0 | 1.21% | 26.5% | 804.0 | 9,262.7 | (1,189.2) | 1,874.4 | 0 | (3,063.5) |
| 2036-11-15 | 2,100 | 15.7 | 32,970.0 | 1,000.0 | 120.0 | 34,090.0 | 1.76% | 27.0% | 750.0 | 8,214.7 | 239.7 | 1,878.1 | 0 | (1,638.4) |

### Owner-cash bridge

| End date | Net income | +D&A | −Capex | −WC investment | −Other reinvestment | +Net borrowing | Owner cash | Margin |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
| 2027-11-15 | (5,760.8) | 7,357.9 | (35,000.0) | 8,748.0 | (194.4) | 13,919.6 | **(10,929.8)** | (112.45%) |
| 2028-11-15 | (9,810.6) | 13,164.5 | (32,000.0) | 5,682.0 | (378.8) | 9,867.9 | **(13,475.0)** | (71.15%) |
| 2029-11-15 | (12,646.9) | 18,104.5 | (25,000.0) | 2,939.0 | (587.8) | 3,313.7 | **(13,877.4)** | (47.22%) |
| 2030-11-15 | (15,527.9) | 21,831.2 | (18,000.0) | 716.8 | (645.1) | (2,846.0) | **(14,471.1)** | (40.38%) |
| 2031-11-15 | (18,352.5) | 24,431.2 | (12,000.0) | (8,184.0) | (558.0) | (2,690.2) | **(17,353.5)** | (46.65%) |
| 2032-11-15 | (13,545.7) | 19,199.3 | (6,000.0) | (7,220.0) | (433.2) | (4,044.3) | **(12,043.9)** | (33.36%) |
| 2033-11-15 | (9,338.7) | 14,879.3 | (6,000.0) | (5,456.0) | (341.0) | (2,247.7) | **(8,504.0)** | (24.94%) |
| 2034-11-15 | (5,586.3) | 11,446.0 | (7,000.0) | (3,972.0) | (231.7) | (176.7) | **(5,520.7)** | (16.68%) |
| 2035-11-15 | (3,063.5) | 9,262.7 | (7,500.0) | (1,675.0) | (167.5) | 58.2 | **(3,085.2)** | (9.21%) |
| 2036-11-15 | (1,638.4) | 8,214.7 | (8,100.0) | (34.1) | (102.3) | 15.8 | **(1,644.3)** | (4.82%) |

### Operating balance sheet and discounting

| End date | PP&E | NWC | Other invested | Invested capital | Debt | Debt/IC | PV owner cash |
|---|---:|---:|---:|---:|---:|---:|---:|
| 2027-11-15 | 52,591.3 | (19,285.1) | 5,065.4 | 38,371.7 | 28,110.4 | 73.26% | (9,976.1) |
| 2028-11-15 | 71,426.8 | (24,967.1) | 5,444.2 | 51,904.0 | 37,978.2 | 73.17% | (11,226.0) |
| 2029-11-15 | 78,322.3 | (27,906.1) | 6,032.0 | 56,448.2 | 41,292.0 | 73.15% | (10,552.4) |
| 2030-11-15 | 74,491.1 | (28,622.9) | 6,677.1 | 52,545.4 | 38,445.9 | 73.17% | (10,043.7) |
| 2031-11-15 | 62,059.9 | (20,438.9) | 7,235.1 | 48,856.2 | 35,755.8 | 73.19% | (10,993.3) |
| 2032-11-15 | 48,860.6 | (13,218.9) | 7,668.3 | 43,310.0 | 31,711.5 | 73.22% | (6,963.9) |
| 2033-11-15 | 39,981.2 | (7,762.9) | 8,009.3 | 40,227.7 | 29,463.8 | 73.24% | (4,488.1) |
| 2034-11-15 | 35,535.3 | (3,790.9) | 8,241.0 | 39,985.4 | 29,287.1 | 73.24% | (2,659.3) |
| 2035-11-15 | 33,772.6 | (2,115.9) | 8,408.5 | 40,065.3 | 29,345.3 | 73.24% | (1,356.5) |
| 2036-11-15 | 33,657.9 | (2,081.8) | 8,510.8 | 40,087.0 | 29,361.2 | 73.24% | (659.9) |

Terminal revenue is $34,430.9; adjusted EBITDA margin 27%; D&A $8,296.8; capex $8,189.0; working-capital investment $34.4; other reinvestment $103.3; and net investment $29.9. Terminal owner cash is $(1,645.2), or (4.78%).

Explicit PV is $(68,919.1), terminal PV $(7,712.8), and excess assets $7,135.8. Unfloored equity is **$(69,496.1), or $(213.05)/share**; reported value is **$0**.

## O4 — Delivery break

This outcome is valued as a restructuring six months after the valuation date, approximately May 15, 2027. It assumes no new lender funding. Reported common value is **$0**; zero-borrow value is unchanged.

### Period 1 through the event

| Metric | O4 outcome through event | Company full-period guidance | Latest-quarter annualized, excluding one-off | Management target/contract evidence |
|---|---:|---:|---:|---|
| Revenue | **3,000.0** | 11,443.6 | 2,623.2 | Target becomes unattainable after rejection/cancellation |
| Adjusted EBITDA margin | **(20.0%)** | Approximately 40% | 21.47% | Customer credits, delay costs and incomplete utilization |
| Capex | **6,000.0** | 42,928.5 | 29,200.0 | Construction stops after financing failure |
| D&A | **1,000.0** | Not given | 1,418.8 | Accelerated burden on completed assets |
| Cash tax | **0** | Not given | Q3 benefit; not annualizable | Losses produce no cash tax |

### Pre-event owner cash

| Item | Amount |
|---|---:|
| Revenue | 3,000.0 |
| Adjusted EBITDA | (600.0) |
| SBC | (180.0) |
| D&A | (1,000.0) |
| EBIT | **(1,780.0)** |
| Interest | (319.3) |
| Tax | 0 |
| Net income common | **(2,099.3)** |
| Plus D&A | 1,000.0 |
| Less capex | (6,000.0) |
| Less WC investment | **2,000.0** |
| Less other reinvestment | (300.0) |
| Net borrowing | 0 |
| **Owner cash** | **(5,399.3)** |

### Recovery

| Recovery or claim | Basis | Amount |
|---|---|---:|
| Cash and restricted cash | Valuation cash plus restricted cash, 100% | 8,747.4 |
| Receivables | 75% recovery [J] | 3,029.9 |
| PP&E | 45% of $29,949.2 [J] | 13,477.1 |
| Nonmarketable investments | 70% [J] | 1,122.7 |
| Other assets | 30% [J] | 1,625.2 |
| **Gross recovery** |  | **28,002.4** |
| Debt principal claim | Filing amount [S] | (16,478.0) |
| Deferred revenue/refund claim | $9,409.2 plus event-period funding | (11,409.2) |
| Lease liabilities | Filing amount [S] | (1,768.8) |
| Accounts payable | Filing amount [S] | (779.0) |
| Other accrued liabilities and tax | Filing amounts [S] | (297.1) |
| Wind-down cost | 10% of gross recovery [J] | (2,800.2) |
| **Common residual before floor** |  | **(5,529.9)** |

Pre-event owner cash plus the common residual is discounted for six months using a decimal Newton-method square root of `1+r`. Unfloored equity PV is $(10,441.5), or **$(32.01)/share**; reported value is **$0**. The recovery haircuts are judgments, not sourced market bids. Customer termination rights and the delivery-failure mechanism are documented in the [Microsoft agreement](https://www.sec.gov/Archives/edgar/data/1513845/000110465925088312/tm2525580d1_6k.htm), [Meta agreement](https://www.sec.gov/Archives/edgar/data/1513845/000110465926027886/tm268879d1_6k.htm), and [New Jersey DEP DataOne enforcement release](https://dep.nj.gov/newsrel/26_0044/).

## Period-1 reconciliation and required deviation explanations

Period-1 guidance bridges are:

\[
(3{,}000.0-1{,}962.1)\times46/92
+12{,}500.0\times319/365
=11{,}443.6\ revenue,
\]

\[
(27{,}000.0-15{,}430.7)\times46/92
+42{,}500.0\times319/365
=42{,}928.5\ capex.
\]

The latest-quarter recurring run rate removes the entire $325 million strategic-partnership item from both revenue and group adjusted EBITDA:

\[
(980.8-325.0)\times4=2{,}623.2,
\]

\[
(465.8-325.0)/(980.8-325.0)=21.47\%.
\]

This is a conservative sensitivity because it assumes the one-off revenue carried no direct cost.

- O1 revenue is 3.55% above the period guidance bridge and adjusted EBITDA margin is 2 percentage points above guidance. This is supported only within O1 by platform expansion, Token Factory growth, customer workload expansion and the cross-calendar timing of the period. It remains below the $12–$13 billion calendar-2027 target after allowing for the 2026 stub.
- O2 revenue, margin and capex are within 1% of the period bridges.
- O3 revenue is 15.06% below the guidance bridge and capex is 18.47% below it because pricing, utilization and lender support weaken; those are the outcome’s causal conditions.
- Every operating outcome is more than 10% above the recurring Q3 revenue run rate because Microsoft and Meta capacity starts during 2027. The company itself guides from a roughly $2.6 billion recurring annualized Q3 base to $12–$13 billion of 2027 revenue.
- O1–O3 capex is 47.3%, 45.5% and 19.9% above the Q3 annualized run rate, respectively. O1 and O2 follow 2027 guidance; O3 curtails construction.
- O1–O3 period-1 D&A exceeds the Q3 annualized run rate by 467%, 464% and 419%. This follows commissioning tens of billions of forecast capex and is the principal reason full-period net income remains negative despite management’s Q4 pre-tax target.
- O4 is a six-month, event-truncated path and is not comparable with full-period guidance.

The guidance, prepayment, capacity and target inputs come from the [Q3 2026 shareholder letter, capacity, financial update and 2026/2027 outlook, pp. 9–17](https://www.sec.gov/Archives/edgar/data/1513845/000110465926126008/tm2629571d1_ex99-2.htm). The one-off partnership revenue comes from [Q3 MD&A, “Revenue”](https://www.sec.gov/Archives/edgar/data/1513845/000110465926126238/nbis-ex99d1.htm).

## Assumption register

| Assumption | Definition and units | Period/value | Outcomes | Evidence | Uncertainty |
|---|---|---|---|---|---|
| Capacity revenue | Average accepted MW × annual revenue/MW | O1 440→3,920 MW and $25.5→$18.4m/MW; O2 430→2,925 and $25.2→$16.3; O3 400→2,100 and $23.5→$15.7 | O1–O3 | Management reports >$25m weighted-average ACV/MW but does not disclose active MW or utilization. [Q3 letter, Customers](https://www.sec.gov/Archives/edgar/data/1513845/000110465926126008/tm2629571d1_ex99-2.htm) | High: active MW, utilization and cohort pricing are undisclosed. Values are [J]. |
| Platform revenue | Token Factory, managed inference, software and partner-funded revenue | O1 $550→$45,000; O2 $450→$3,500; O3 $250→$1,000 | O1–O3 | Token Factory’s run rate, Tavily requests, platform integrations and customer expansions. [Q3 letter, Cloud and Customers](https://www.sec.gov/Archives/edgar/data/1513845/000110465926126008/tm2629571d1_ex99-2.htm) | Very high: no separate audited platform revenue or margin. |
| Other businesses | Combined Avride/TripleTen revenue; associated costs inside margins | $70–$620 | O1–O3 | Latest segment disclosure shows small revenue and losses. [Q3 interim statements, segment note](https://www.sec.gov/Archives/edgar/data/1513845/000110465926126238/nbis-ex99d2.htm) | No standalone optional value assumed. |
| Adjusted EBITDA | Revenue after recurring cash operating costs, before SBC and D&A | O1 42%→51%; O2 40%→43%; O3 28%→27% | O1–O3 | Q3 AI-cloud adjusted EBITDA was 53.2%; recurring group sensitivity is 21.47%. [Q3 letter, Financial Update](https://www.sec.gov/Archives/edgar/data/1513845/000110465926126008/tm2629571d1_ex99-2.htm) | Segment costs attached to one-off revenue are undisclosed. |
| SBC | Real expense deducted from adjusted EBITDA | O1/O2 4%→1.8%; O3 5%→2.2% | O1–O3 | TTM SBC $221.4 and unrecognized awards $702.8. [Q3 interim Note 14](https://www.sec.gov/Archives/edgar/data/1513845/000110465926126238/nbis-ex99d2.htm) | Dilution is held in the fixed conservative share count rather than forecast issuance. |
| Useful life | 80% of capex treated as five-year compute; 20% as 15-year facility/power assets, half-year convention | All ten periods | O1–O3 | Nebius changed server/network equipment to a five-year life and says compute requires replacement; exact forecast capex mix is absent. [2025 20-F, Item 5 and PP&E policy](https://www.sec.gov/Archives/edgar/data/1513845/000110465926052948/nbis-20251231x20f.htm) | The 80/20 split is [J] and materially affects D&A, debt and replacement capex. |
| Working capital | Receivables/prepayments/payables/deferred revenue; customer funds are operating liabilities | Sources through initial construction, then reversal around contract maturity | O1–O3 | Deferred revenue was $9,409.2; Q3 deal prepayments exceeded associated capex. [Q3 interim Note 4](https://www.sec.gov/Archives/edgar/data/1513845/000110465926126238/nbis-ex99d2.htm); [Q3 letter](https://www.sec.gov/Archives/edgar/data/1513845/000110465926126008/tm2629571d1_ex99-2.htm) | Contract-level prepayment and refund schedules are undisclosed. |
| Other reinvestment | Construction advances, deposits and operating assets outside PP&E/NWC; no acquisition line | 0.3%–3.0% of revenue | O1–O3 | $1,462.4 exposure to construction VIEs and $230.6 October advance. [Q3 interim Note 4, Notes Receivable](https://www.sec.gov/Archives/edgar/data/1513845/000110465926126238/nbis-ex99d2.htm) | Exact relationship with future capacity is undisclosed. |
| Financing share | `L × (capex−D&A+WC investment+other reinvestment)` | `L=72.9210451941%` | O1–O3 | Balance sheet and operating-capital derivation. Debt principal is $16,478 but accounting debt used for `L` is $14,190.8. [Q3 interim F-2 and Note 12](https://www.sec.gov/Archives/edgar/data/1513845/000110465926126238/nbis-ex99d2.htm) | No sourced evidence supports a different lender share in O1–O3. O4 assumes none because it is the default mechanism. |
| Interest | Opening debt × annual rate | 4.50%, 5.25%, 5.75%, 6.00%, 6.25%, then 6.40% | O1–O3 | Existing coupons, SOFR+2.50% asset-backed loan, SOFR+2.75% Citi bridge, and [New York Fed reference-rate data](https://www.newyorkfed.org/markets/data-hub). | Refinancing spread and debt capacity are highly uncertain. |
| Tax | Cash tax after interest; no tax benefit booked on losses | O1 0→25.8%; O2 largely zero because losses; O3 zero | O1–O3 | Dutch rate 25.8%; substantial Dutch and U.S. NOLs. [Q3 interim Note 10](https://www.sec.gov/Archives/edgar/data/1513845/000110465926126238/nbis-ex99d2.htm); [2025 20-F tax note](https://www.sec.gov/Archives/edgar/data/1513845/000110465926052948/nbis-20251231x20f.htm) | NOL use limits and jurisdictional profit mix are undisclosed. |
| Terminal growth | Nominal perpetual revenue growth | O1 4%; O2 3%; O3 1% | O1–O3 | [J], with period-10 growth within 1.53, 1.40 and 0.76 percentage points, respectively | No reverse DCF or market estimate used. |
| Terminal RONIC | `g ÷ reinvestment rate` | O1/O2 9.56%; O3 6.00% | O1–O3 | Research found no structural moat beyond period 10. | O1/O2 set equal to `r`; O3 below `r`. |
| Recovery | Asset haircuts and wind-down cost | Cash 100%, AR 75%, PP&E 45%, investments 70%, other 30%, wind-down 10% | O4 | Filing balances and claims are sourced; haircuts are [J]. | No lender valuation or liquidation bid is public. |
| Shares | Fixed diluted denominator | 326.197152m | All | September shares plus prefunded warrant, RSUs and all options; convertible principal remains debt. [Q3 interim Notes 12–14](https://www.sec.gov/Archives/edgar/data/1513845/000110465926126238/nbis-ex99d2.htm) | Conservative because option exercise proceeds are ignored. |

Management expects 75%–85% of 2027 capex to be covered by prepayments, contract-backed financing and balance-sheet resources, but this does not eliminate the model’s large owner shortfalls. Acquisitions and dividends are not separate forecast items.

## Terminal economics and sensitivities

| Outcome | Period-10 growth | `g` | Terminal owner-cash margin | Reinvestment rate | `g/RR` | Balance-sheet RONIC | Aggregate ROIC | `r` |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
| O1 | 5.53% | 4.00% | 7.34% | 41.84% | 9.56% | 9.56% | 10.25% | 9.56% |
| O2 | 1.60% | 3.00% | (1.98%) | 31.38% | 9.56% | 9.56% | 2.61% | 9.56% |
| O3 | 1.76% | 1.00% | (4.78%) | 16.67% | 6.00% | 6.00% | 0.45% | 9.56% |

Balance-sheet RONIC is the following year’s growth in terminal NOPAT divided by terminal-year net investment; it reproduces `g/RR`. O1’s 10.25% aggregate ROIC is not a return on new capital—it reflects the cumulative asset base and operating liabilities. No outcome assumes new-capital returns above `r`, because the Microsoft and Meta lock-in moats expire around 2031–2032.

The pre-fade sensitivity holds period-5 growth, adjusted EBITDA, SBC, capex/revenue, working-capital and other-reinvestment ratios through period 10. It is mechanical and deliberately preserves economics that the research says are time-boxed.

| Outcome | Base reported / unfloored | Net borrowing zero | `r−100 bp` | `r+100 bp` | No fade |
|---|---:|---:|---:|---:|---:|
| O1 | $112.30 / $112.30 | $0 / $(51.89) | $178.28 | $68.36 | $531.01 |
| O2 | $0 / $(212.18) | $0 / $(253.83) | $0 / $(225.49) | $0 / $(200.94) | $0 / $(228.80) |
| O3 | $0 / $(213.05) | $0 / $(229.38) | $0 / $(226.59) | $0 / $(201.32) | $0 / $(324.42) |
| O4 | $0 / $(32.01) | unchanged | $0 / $(32.16) | $0 / $(31.86) | Not applicable |

## Limitations

The valuation remains especially sensitive to information Nebius does not disclose:

- accepted active MW and utilization;
- capex split between five-year compute and longer-life facilities;
- contract-level prepayments, refunds and remaining construction cost;
- platform revenue, gross margin, retention and renewal rates;
- lifecycle GPU resale value and maintenance capex;
- committed debt capacity beyond currently disclosed facilities; and
- the cost attached to nonrecurring partnership revenue.

The $26.95 probability-weighted result is a **scenario value**, not a statistical expectation or market-price target. No market quotation, consensus estimate, analyst price target or reverse DCF entered the calculation.

## Change log

| Finding | ID | Probability before → after | Value before → after |
|---|---|---:|---:|
| M1 | O1 | 24% → 24% | Not modeled → **$112.30** |
| M2 | O2 | 46% → 46% | Not modeled → **$0**; unfloored $(212.18) |
| M3 | O3 | 22% → 22% | Not modeled → **$0**; unfloored $(213.05) |
| M4 | O4 | 8% → 8% | Not modeled → **$0**; unfloored $(32.01) |

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| **O1** | **Platform scale** | **24%** | **$112.30** |
| **O2** | **Contracted build** | **46%** | **$0.00** |
| **O3** | **Capacity trap** | **22%** | **$0.00** |
| **O4** | **Delivery break** | **8%** | **$0.00** |
|  | **Probability-weighted scenario value** | **100%** | **$26.95** |