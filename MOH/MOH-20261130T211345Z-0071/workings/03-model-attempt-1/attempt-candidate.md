**Constants — November 30, 2026 | \(r=0.0493+0.0441=0.0934\) exactly | 52.5 million diluted MOH shares, estimated | $308 million excess assets for going concerns | \(L=3{,}975/7{,}822=0.5081820506264382510866785988\) | USD millions except per-share amounts, dates and percentages.** [U.S. Treasury, November 30, 2026 Daily Treasury Par Yield Curve, 10-year column](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?type=daily_treasury_yield_curve&field_tdr_date_value_month=202611), [Aswath Damodaran, November 1, 2026 implied U.S. ERP, trailing 12 months with adjusted payout](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm), [Molina, September 2026 Form 10-Q, cover, p. 4, Note 3 and pp. 30–34](https://www.sec.gov/Archives/edgar/data/1179929/000117992926000045/moh-20260930.htm)

## Outcome values and schedules

**Probability-weighted value is $157.28 per share.** Rate Realignment is worth **$232.88**, Funding Reset **$60.84**, Contract Displacement **$93.25**, and Financial Restructuring **$0.00**. Contract Displacement has a sharper initial revenue loss than Funding Reset. Its surviving contracts regain more underwriting margin, and some claims-related capital is released after members transfer. The PowerShell model uses decimal arithmetic and repeated multiplication for discounting. It passed the known calculation and annual balance-sheet checks. All external sources were retrieved November 30, 2026. [03-model-owner-cash-flow.ps1](/C:/Users/Dylan/projects/company-reports/MOH/MOH-20261130T211345Z-0071/workings/03-model-owner-cash-flow.ps1)

### Opening balance and first period

**Period 1 runs from December 1, 2026 through November 30, 2027.** Periods 2–10 end November 30, 2028–2036. Each period combines December of the preceding fiscal year and January through November of the current year. Annual expense and premium inputs are prorated except for medical claims. December claims carry a seasonal MCR uplift of 0.4 percentage points in Medicaid, 0.8 in Medicare and 4.5 in Marketplace. The prior December uses the separately modeled Q4 2026 rates. [Molina, October 22, 2026 earnings call, CFO prepared remarks on Q4 seasonality](https://earningsapi.io/transcripts/molina-healthcare-inc_moh_earnings_call_transcript_2026-10-22)

**Q4 2026 bridge.** The approximately $42,000 million full-year premium guide less $30,873 million filed through September gives $11,127 million for Q4. I allocate it to Medicaid $8,850 million, Medicare $1,625 million and Marketplace $652 million. The residual Other premium is zero in Q4. Against Q3 premium of $10,457 million, the increase is chiefly the October Florida launch. Q4 segment MCRs are 93.7%, 94.7% and 96.1%, respectively. Normalized G&A is $645 million including $30 million of SBC, compared with reported Q3 G&A of $710 million. The lower figure assumes launch-driven operating leverage and removes the separate acquisition integration adjustment. Service revenue is $23 million, D&A $37 million, investment income on operating balances $96.9 million, and capex $28 million. These inputs yield $86.6 million EBIT and $24.9 million normalized net income. Full-year guidance amounts less filed nine-month results imply Q4 GAAP and adjusted net income of approximately $10 million and $27 million. The model retains acquired-intangible amortization in earnings and excludes the separately guided integration adjustment for completed deals. [Molina, Q3 2026 Exhibit 99.1, income statement and guidance reconciliation](https://www.sec.gov/Archives/edgar/data/1179929/000117992926000042/moh3q26_er.htm), [Molina, November 6, 2026 Form 8-K, Item 7.01](https://www.sec.gov/Archives/edgar/data/1179929/000143774926035576/moh20261106_8k.htm), [Florida AHCA, CMS Plan Transition, overview](https://ahca.myflorida.com/medicaid/statewide-medicaid-managed-care/2025-2030-smmc-plans/cms-plan-transition.html)

**Cash through the valuation date.** September operating cash and investments of $8,616 million equal $4,479 million cash plus $4,100 million investments plus $345 million restricted investments less $308 million excess. With no intervening published balance sheet, I estimate October–November cash generation of $22.6 million as two-thirds of normalized Q4 net income plus D&A less capex. I assume no net settlement, borrowing, repurchase or other financing movement through November. I retain the estimated cash in operating liquidity. October and November earnings stop at the opening balance sheet. The November 30 modeled opening has $8,638.6 million operating liquidity, $322.7 million PP&E and software, $2,068.3 million goodwill and intangibles, $5,204.6 million net operating working capital including liquidity, $3,975 million financing debt and $3,863.6 million operating equity. The status of intervening settlements and actual parent cash is unverified. [Molina, September 2026 Form 10-Q, pp. 4, 6 and 30–34](https://www.sec.gov/Archives/edgar/data/1179929/000117992926000045/moh-20260930.htm)

### Operating income and net income to common

Medicaid, Medicare and Marketplace columns are premiums. Total revenue includes Other service revenue, operating investment income and premium taxes. Premium tax expense equals premium tax revenue. Other service costs equal 89% of service revenue. G&A includes SBC. Each income line below is derived from the inputs in the assumptions section.

| ID / period | Medicaid | Medicare | Marketplace | Revenue | Medical costs | G&A | D&A | EBIT | EBIT margin | Interest | Tax | Net income |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| A1 | 37,717.4 | 5,870.1 | 1,751.5 | 47,942.0 | 41,937.0 | 2,983.4 | 148.3 | 660.5 | 1.4% | 212.7 | 114.2 | 333.7 |
| A2 | 39,668.9 | 6,275.4 | 1,798.6 | 50,482.5 | 43,757.1 | 3,152.9 | 150.9 | 1,094.0 | 2.2% | 223.2 | 222.1 | 648.7 |
| A3 | 42,488.2 | 6,729.7 | 1,936.7 | 54,069.4 | 46,481.7 | 3,352.6 | 155.4 | 1,589.7 | 2.9% | 246.6 | 342.5 | 1,000.6 |
| A4 | 44,682.8 | 7,163.9 | 2,056.8 | 56,967.8 | 48,846.8 | 3,525.7 | 160.3 | 1,813.6 | 3.2% | 258.7 | 396.5 | 1,158.4 |
| A5 | 46,590.7 | 7,574.3 | 2,168.1 | 59,525.2 | 51,038.7 | 3,673.8 | 163.7 | 1,911.1 | 3.2% | 289.0 | 413.6 | 1,208.5 |
| A6 | 48,487.6 | 7,975.3 | 2,267.9 | 62,056.9 | 53,270.6 | 3,834.6 | 166.8 | 1,932.0 | 3.1% | 304.5 | 415.0 | 1,212.5 |
| A7 | 50,343.4 | 8,357.2 | 2,357.8 | 64,515.1 | 55,447.6 | 3,998.3 | 169.0 | 1,935.6 | 3.0% | 332.6 | 408.8 | 1,194.2 |
| A8 | 52,071.6 | 8,706.6 | 2,441.3 | 66,798.1 | 57,447.3 | 4,146.7 | 172.4 | 1,963.4 | 2.9% | 341.2 | 413.7 | 1,208.5 |
| A9 | 53,744.7 | 9,033.4 | 2,520.0 | 68,993.6 | 59,370.1 | 4,289.6 | 176.6 | 1,988.8 | 2.9% | 349.0 | 418.1 | 1,221.6 |
| A10 | 55,388.0 | 9,352.4 | 2,598.3 | 71,148.5 | 61,257.9 | 4,430.3 | 180.8 | 2,012.5 | 2.8% | 356.5 | 422.3 | 1,233.7 |
| B1 | 36,498.5 | 5,804.0 | 1,639.9 | 46,479.8 | 40,775.5 | 2,906.6 | 142.6 | 507.9 | 1.1% | 212.7 | 75.3 | 219.9 |
| B2 | 37,339.5 | 6,126.2 | 1,608.1 | 47,680.4 | 41,791.1 | 3,011.3 | 141.5 | 534.2 | 1.1% | 221.4 | 79.8 | 233.1 |
| B3 | 37,409.1 | 6,522.4 | 1,679.7 | 48,249.0 | 42,284.6 | 3,051.0 | 138.7 | 545.2 | 1.1% | 248.1 | 75.8 | 221.4 |
| B4 | 37,726.6 | 6,902.2 | 1,747.6 | 49,049.5 | 42,977.9 | 3,106.8 | 136.3 | 560.8 | 1.1% | 250.8 | 79.0 | 230.9 |
| B5 | 38,421.9 | 7,254.9 | 1,811.1 | 50,213.5 | 43,961.6 | 3,173.0 | 133.8 | 623.1 | 1.2% | 272.7 | 89.3 | 261.0 |
| B6 | 39,425.1 | 7,573.4 | 1,874.6 | 51,674.8 | 45,238.1 | 3,255.7 | 132.7 | 658.8 | 1.3% | 287.2 | 94.8 | 276.9 |
| B7 | 40,498.8 | 7,866.0 | 1,930.6 | 53,176.2 | 46,534.9 | 3,340.4 | 132.5 | 709.8 | 1.3% | 318.7 | 99.7 | 291.4 |
| B8 | 41,585.8 | 8,144.4 | 1,985.6 | 54,677.1 | 47,827.6 | 3,429.2 | 132.8 | 759.8 | 1.4% | 323.9 | 111.1 | 324.7 |
| B9 | 42,662.4 | 8,407.7 | 2,040.2 | 56,150.8 | 49,114.9 | 3,521.2 | 134.9 | 784.0 | 1.4% | 329.3 | 116.0 | 338.8 |
| B10 | 43,724.5 | 8,661.8 | 2,094.3 | 57,598.8 | 50,381.6 | 3,612.1 | 137.1 | 805.4 | 1.4% | 334.5 | 120.1 | 350.9 |
| C1 | 37,568.8 | 5,870.1 | 1,751.5 | 47,786.4 | 41,819.8 | 2,981.8 | 147.9 | 631.1 | 1.3% | 212.7 | 106.7 | 311.7 |
| C2 | 35,342.6 | 5,536.9 | 1,766.4 | 45,145.7 | 39,316.6 | 3,027.2 | 139.3 | 574.5 | 1.3% | 223.3 | 89.5 | 261.6 |
| C3 | 35,924.3 | 5,556.3 | 1,865.1 | 45,858.2 | 39,897.7 | 3,047.1 | 139.2 | 651.1 | 1.4% | 243.0 | 104.0 | 304.0 |
| C4 | 37,612.3 | 5,859.9 | 1,959.8 | 48,044.7 | 41,749.3 | 3,147.5 | 140.7 | 783.8 | 1.6% | 250.2 | 136.1 | 397.6 |
| C5 | 39,326.9 | 6,159.6 | 2,042.0 | 50,249.0 | 43,658.1 | 3,245.2 | 141.0 | 880.6 | 1.8% | 278.9 | 153.4 | 448.2 |
| C6 | 40,808.1 | 6,435.8 | 2,120.3 | 52,188.4 | 45,347.6 | 3,343.9 | 141.2 | 943.1 | 1.8% | 298.7 | 164.3 | 480.0 |
| C7 | 42,145.9 | 6,684.7 | 2,189.2 | 53,937.9 | 46,880.4 | 3,444.7 | 140.9 | 979.2 | 1.8% | 333.5 | 164.7 | 481.0 |
| C8 | 43,394.7 | 6,915.0 | 2,257.2 | 55,573.2 | 48,310.7 | 3,548.3 | 142.6 | 1,003.8 | 1.8% | 340.1 | 169.3 | 494.5 |
| C9 | 44,568.3 | 7,144.4 | 2,325.1 | 57,129.0 | 49,667.0 | 3,647.6 | 145.2 | 1,029.9 | 1.8% | 347.1 | 174.1 | 508.7 |
| C10 | 45,723.1 | 7,367.5 | 2,392.7 | 58,657.4 | 51,003.8 | 3,745.1 | 147.8 | 1,050.9 | 1.8% | 353.9 | 177.7 | 519.3 |

### Operating balance sheet

Other assets are $396 million in every row, including $267 million of deferred tax assets. Operating liabilities include the displayed claims payable, amounts due governments, other operating accruals, deferred revenue and $153 million of other long-term operating liabilities. Operating assets equal operating liabilities plus financing debt plus operating equity in every unrounded row.

| ID / period | Operating liquidity | Receivables and prepaids | PP&E and software | Goodwill and intangibles | Assets | Claims payable | Operating liabilities | Debt | Equity | Net operating WC |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| A1 | 9,339.8 | 4,247.8 | 319.9 | 2,040.3 | 16,343.9 | 5,395.3 | 8,118.6 | 4,171.5 | 4,053.8 | 5,622.0 |
| A2 | 9,858.9 | 4,473.1 | 321.9 | 2,016.0 | 17,065.9 | 5,705.3 | 8,564.8 | 4,311.6 | 4,189.4 | 5,920.1 |
| A3 | 10,537.9 | 4,792.7 | 331.6 | 1,993.8 | 18,051.9 | 6,113.0 | 9,166.0 | 4,507.3 | 4,378.7 | 6,317.6 |
| A4 | 11,077.2 | 5,050.2 | 342.3 | 1,973.7 | 18,839.4 | 6,441.5 | 9,650.3 | 4,661.3 | 4,527.8 | 6,630.1 |
| A5 | 11,548.3 | 5,277.9 | 353.6 | 1,956.4 | 19,532.2 | 6,731.8 | 10,078.4 | 4,795.8 | 4,658.0 | 6,900.8 |
| A6 | 12,010.4 | 5,502.5 | 363.7 | 1,941.2 | 20,213.9 | 7,018.3 | 10,500.8 | 4,927.6 | 4,785.5 | 7,165.1 |
| A7 | 12,455.9 | 5,720.6 | 373.0 | 1,928.1 | 20,873.8 | 7,296.5 | 10,910.9 | 5,054.4 | 4,908.3 | 7,418.6 |
| A8 | 12,865.2 | 5,923.1 | 382.5 | 1,916.9 | 21,483.6 | 7,554.7 | 11,291.7 | 5,170.9 | 5,021.0 | 7,649.6 |
| A9 | 13,255.5 | 6,117.8 | 392.3 | 1,906.8 | 22,068.4 | 7,803.1 | 11,657.9 | 5,282.0 | 5,128.5 | 7,868.4 |
| A10 | 13,669.8 | 6,309.0 | 402.4 | 1,897.7 | 22,674.9 | 8,047.0 | 12,017.4 | 5,407.5 | 5,249.9 | 8,114.3 |
| B1 | 9,162.0 | 4,117.0 | 318.0 | 2,040.3 | 16,033.3 | 5,229.1 | 7,873.3 | 4,138.3 | 4,021.7 | 5,558.7 |
| B2 | 9,465.5 | 4,223.0 | 313.5 | 2,016.0 | 16,414.0 | 5,386.3 | 8,094.6 | 4,219.3 | 4,100.1 | 5,746.9 |
| B3 | 9,624.0 | 4,273.3 | 306.8 | 1,993.8 | 16,594.0 | 5,473.4 | 8,212.1 | 4,251.1 | 4,130.8 | 5,838.2 |
| B4 | 9,808.6 | 4,345.0 | 302.0 | 1,973.7 | 16,825.3 | 5,588.4 | 8,370.5 | 4,288.2 | 4,166.7 | 5,936.2 |
| B5 | 10,019.9 | 4,449.2 | 299.4 | 1,956.4 | 17,121.0 | 5,722.3 | 8,567.4 | 4,338.3 | 4,215.2 | 6,054.7 |
| B6 | 10,263.4 | 4,578.9 | 299.2 | 1,941.2 | 17,478.8 | 5,889.2 | 8,812.9 | 4,395.4 | 4,270.5 | 6,182.4 |
| B7 | 10,536.9 | 4,712.2 | 300.6 | 1,928.1 | 17,873.8 | 6,060.6 | 9,064.9 | 4,468.1 | 4,340.8 | 6,337.2 |
| B8 | 10,808.6 | 4,845.3 | 303.1 | 1,916.9 | 18,269.9 | 6,231.8 | 9,316.5 | 4,541.5 | 4,411.9 | 6,490.3 |
| B9 | 11,073.5 | 4,975.9 | 305.8 | 1,906.8 | 18,658.0 | 6,399.8 | 9,563.7 | 4,613.2 | 4,481.2 | 6,638.8 |
| B10 | 11,359.2 | 5,104.3 | 308.5 | 1,897.7 | 19,065.8 | 6,564.9 | 9,806.4 | 4,697.0 | 4,562.3 | 6,810.1 |
| C1 | 9,331.8 | 4,233.9 | 319.9 | 2,040.3 | 16,322.0 | 5,377.7 | 8,092.5 | 4,173.6 | 4,055.8 | 5,626.2 |
| C2 | 9,019.6 | 3,995.5 | 312.0 | 2,016.0 | 15,739.1 | 5,181.5 | 7,752.1 | 4,050.4 | 3,936.6 | 5,416.0 |
| C3 | 9,232.6 | 4,061.1 | 303.3 | 1,993.8 | 15,986.8 | 5,223.2 | 7,833.4 | 4,135.0 | 4,018.4 | 5,613.3 |
| C4 | 9,631.6 | 4,256.5 | 296.3 | 1,973.7 | 16,554.1 | 5,429.1 | 8,157.7 | 4,258.5 | 4,137.9 | 5,883.4 |
| C5 | 10,004.8 | 4,453.0 | 291.4 | 1,956.4 | 17,101.5 | 5,655.9 | 8,503.3 | 4,361.0 | 4,237.2 | 6,107.4 |
| C6 | 10,341.8 | 4,625.0 | 288.7 | 1,941.2 | 17,592.7 | 5,874.3 | 8,825.8 | 4,446.7 | 4,320.1 | 6,293.9 |
| C7 | 10,663.1 | 4,780.1 | 288.5 | 1,928.1 | 18,055.8 | 6,071.4 | 9,116.7 | 4,534.3 | 4,404.8 | 6,479.5 |
| C8 | 10,986.5 | 4,925.0 | 288.5 | 1,916.9 | 18,512.9 | 6,255.5 | 9,388.5 | 4,628.4 | 4,496.0 | 6,676.0 |
| C9 | 11,293.9 | 5,062.8 | 288.5 | 1,906.8 | 18,948.1 | 6,430.5 | 9,646.9 | 4,718.2 | 4,582.9 | 6,862.8 |
| C10 | 11,596.0 | 5,198.3 | 288.5 | 1,897.7 | 19,376.5 | 6,602.5 | 9,900.9 | 4,806.9 | 4,668.7 | 7,046.4 |

### Owner cash flow and terminal value

Owner cash flow equals net income plus D&A, less capex, operating working-capital investment and other reinvestment, plus net borrowing. Other reinvestment is zero in the explicit forecasts. A negative working-capital figure is a release. Negative borrowing is a debt repayment. The economic equity roll uses net income after SBC less owner cash. It treats SBC as compensation paid in cash-equivalent value and holds the diluted denominator constant.

| ID / period | Capex | WC investment | Net investment | Net borrowing | Owner cash flow | Present value |
|---|---:|---:|---:|---:|---:|---:|
| A1 | 117.6 | 417.4 | 386.7 | 196.5 | 143.5 | 131.2 |
| A2 | 128.5 | 298.1 | 275.8 | 140.1 | 513.1 | 429.2 |
| A3 | 142.8 | 397.5 | 384.9 | 195.6 | 811.2 | 620.6 |
| A4 | 150.9 | 312.5 | 303.1 | 154.1 | 1,009.3 | 706.1 |
| A5 | 157.7 | 270.7 | 264.7 | 134.5 | 1,078.3 | 690.0 |
| A6 | 161.7 | 264.3 | 259.3 | 131.8 | 1,085.0 | 634.9 |
| A7 | 165.1 | 253.5 | 249.5 | 126.8 | 1,071.5 | 573.5 |
| A8 | 170.7 | 231.0 | 229.3 | 116.5 | 1,095.8 | 536.4 |
| A9 | 176.3 | 218.9 | 218.6 | 111.1 | 1,114.1 | 498.8 |
| A10 | 181.8 | 245.9 | 246.9 | 125.5 | 1,112.3 | 455.4 |
| B1 | 109.9 | 354.1 | 321.4 | 163.3 | 61.8 | 56.6 |
| B2 | 112.7 | 188.2 | 159.4 | 81.0 | 154.7 | 129.4 |
| B3 | 109.8 | 91.3 | 62.5 | 31.8 | 190.6 | 145.8 |
| B4 | 111.3 | 97.9 | 72.9 | 37.1 | 195.1 | 136.5 |
| B5 | 114.0 | 118.5 | 98.7 | 50.2 | 212.5 | 136.0 |
| B6 | 117.3 | 127.7 | 112.4 | 57.1 | 221.6 | 129.7 |
| B7 | 120.7 | 154.8 | 143.0 | 72.7 | 221.1 | 118.3 |
| B8 | 124.1 | 153.1 | 144.5 | 73.4 | 253.6 | 124.2 |
| B9 | 127.5 | 148.5 | 141.0 | 71.7 | 269.4 | 120.6 |
| B10 | 130.8 | 171.3 | 164.9 | 83.8 | 269.8 | 110.5 |
| C1 | 117.2 | 421.6 | 390.9 | 198.6 | 119.5 | 109.3 |
| C2 | 107.0 | −210.2 | −242.5 | −123.2 | 380.9 | 318.6 |
| C3 | 108.4 | 197.2 | 166.4 | 84.6 | 222.2 | 169.9 |
| C4 | 113.6 | 270.2 | 243.0 | 123.5 | 278.1 | 194.5 |
| C5 | 118.8 | 224.0 | 201.8 | 102.5 | 349.0 | 223.3 |
| C6 | 123.4 | 186.5 | 168.7 | 85.7 | 397.1 | 232.4 |
| C7 | 127.5 | 185.6 | 172.2 | 87.5 | 396.3 | 212.1 |
| C8 | 131.4 | 196.5 | 185.3 | 94.2 | 403.4 | 197.5 |
| C9 | 135.1 | 186.8 | 176.7 | 89.8 | 421.7 | 188.8 |
| C10 | 138.7 | 183.6 | 174.5 | 88.7 | 433.5 | 177.5 |

Period-11 EBIT grows at \(g\) with period-10 operating margin. Interest uses period-10 closing debt and the mature borrowing rate. Period-11 reinvestment is \(g/R\) times NOPAT. Simply scaling period-10 capex, D&A and working-capital balances would imply $244.5 million, $163.7 million and $166.8 million of growth investment in A, B and C. The required \(g/R\) calculation adds $251.5 million, $0.9 million and $48.0 million, respectively, to those amounts. This matters most to A, where carrying forward the explicit schedule’s incremental capital economics indefinitely would raise value.

| Terminal calculation | A | B | C |
|---|---:|---:|---:|
| Discount rate \(r\) | 9.34% | 9.34% | 9.34% |
| Period-10 premium growth | 3.125% | 2.580% | 2.675% |
| Perpetual growth \(g\) | 3.00% | 2.50% | 2.50% |
| Return on new capital \(R\) | 9.34% | 9.34% | 9.34% |
| NOPAT reinvested \(g/R\) | 32.12% | 26.77% | 26.77% |
| Period-11 EBIT | 2,072.9 | 825.6 | 1,077.2 |
| Period-11 NOPAT | 1,544.3 | 615.0 | 802.5 |
| Period-11 interest | 365.0 | 340.5 | 360.5 |
| Period-11 net income | 1,272.4 | 361.3 | 533.9 |
| Period-11 net investment | 496.0 | 164.6 | 214.8 |
| Period-11 borrowing | 252.1 | 83.7 | 109.2 |
| Period-11 owner cash flow | 1,028.4 | 280.4 | 428.3 |
| Terminal value at period 10 | 16,221.4 | 4,099.1 | 6,261.4 |
| PV of terminal value | 6,642.0 | 1,678.4 | 2,563.8 |
| PV of periods 1–10 | 5,276.2 | 1,207.4 | 2,023.9 |
| Excess assets | 308.0 | 308.0 | 308.0 |
| Equity value | 12,226.2 | 3,193.8 | 4,895.7 |
| Unfloored value per share | $232.88 | $60.84 | $93.25 |
| Floored value per share | **$232.88** | **$60.84** | **$93.25** |

**D — Financial Restructuring.** The middle recovery case assumes loss of refinancing access, claims runoff and no material sale proceeds for contract intangibles. The illustrative waterfall starts at reported assets of $15,652 million and liabilities of $11,497 million. From assets, subtract $2,073 million of goodwill and intangibles, $267 million of deferred tax assets, a 35% haircut on $4,388 million of receivables, prepaids, fixed and other assets, $350 million of incremental claims and capital leakage, and $350 million of estate and transition costs. Cash and investments enter this waterfall once. These stress deductions and the period-3 timing are judgments. The resulting **−$420.8 million** residual is **−$6.13 per share** discounted at 9.34%, floored to **$0.00**. There are no modeled pre-distress shareholder distributions. A going-concern sale of regulated plans could improve recovery. Subsidiary claims priority, regulatory capital and parent debt would determine how much reaches common. The Friday Health precedent supports those recovery mechanics and supplies no Molina-specific recovery rate. [Molina, September 2026 Form 10-Q, p. 4, Note 7 and pp. 30–34](https://www.sec.gov/Archives/edgar/data/1179929/000117992926000045/moh-20260930.htm), [Georgia Office of the Commissioner of Insurance, May 31, 2023 Friday Health announcement](https://oci.georgia.gov/press-releases/2023-05-31/important-announcement-regarding-friday-health-plans-georgia-inc), [Friday Health Plans of Colorado receiver, Liquidation FAQs](https://fridayhealthplansofcolorado-inreceivership.com/english)

## Material assumptions and evidence

All forecasts and cash haircuts are judgments. Reported historical inputs and contract or rule status are sourced. The tables and valuation bridges are derived.

### Revenue and earnings

- **FY2027 revenue bridge, A–C.** The Q4 bridge produces calendar FY2026 premiums of $33,025 million Medicaid, $6,323 million Medicare, $2,646 million Marketplace and $6 million Other. The FY2027 starting bases remove an assumed $1,000 million of Q4 Florida premium and management’s approximately $1,000 million of traditional MAPD premium. I add FY2027 Florida premium of **$3,850 / $3,750 / $3,850 million** in A/B/C. The first-year Medicaid scope entries of **+$1,150 / +$650 / +$1,050 million** capture incremental integrated coverage and other program growth net of California’s confirmed January 2027 transfer of affected Medi-Cal members to fee-for-service. Molina’s own premium exposure to that transfer is unverified. The Texas standstill supports conditional timing of later incremental awards. C’s modeled loss concerns a hypothetical existing cohort, with size benchmarked to a large Molina state book, rather than a prediction of a specific state’s decision. [Molina, FY2025 Form 10-K, pp. 7–10](https://www.sec.gov/Archives/edgar/data/1179929/000117992926000005/moh-20251231.htm), [Molina, October 22, 2026 earnings call, 2027 premium bridge](https://earningsapi.io/transcripts/molina-healthcare-inc_moh_earnings_call_transcript_2026-10-22), [California DHCS, Fee-for-Service Transition FAQ, January 2027 transition](https://www.dhcs.ca.gov/coverage-ambassadors/medi-cal-changes-toolkit/fee-for-service-transition-faq-for-providers/), [Texas Supreme Court, *In re Cook Children’s Health Plan*, pp. 3–4](https://www.txcourts.gov/media/1463668/251030pc.pdf)
- **FY2027 guidance comparison, A–C.** Calendar premium in the model is **$45,414.5 / $43,891.0 / $45,252.4 million** and normalized net income is **$336.9 / $213.6 / $313.0 million**. Management’s preliminary premium outlook was at least $45 billion and its adjusted earnings building blocks exceeded $9.50 per share. A and C are near that premium outlook. B has heavier eligibility losses and lower initial scope growth. A earns approximately $6.42 per share, or $6.81 if its $28 million of acquired-intangible amortization is added back after tax for comparison. The gap reflects slower capture of operating leverage, residual claims pressure in new and repriced books, and the decision to estimate underwriting from segment costs. The model keeps adjusted bridge items from being credited on top of the same forecast premium and cost effects. [Molina, October 22, 2026 earnings call, CFO 2027 premium and earnings bridge](https://earningsapi.io/transcripts/molina-healthcare-inc_moh_earnings_call_transcript_2026-10-22)
- **Volume, yield and timing, A–C.** Each fiscal year’s retained segment premium is prior premium × \(1+\) yield change × \(1+\) volume change, plus any discrete scope change. Yield includes rate and mix. A recognizes some conditional award growth in 2028–30 as Florida matures and rates move closer to trend. B applies heavier enrollment loss and negative scope in the funding phase-in. C places the existing Medicaid displacement in fiscal 2028, carries a smaller loss into 2029 and assumes partial replacement thereafter. Its Medicare volume losses incorporate linked duals attrition. Marketplace volume contracts sharply at repricing, then stabilizes. [Molina, September 2026 Form 10-Q, pp. 26–30](https://www.sec.gov/Archives/edgar/data/1179929/000117992926000045/moh-20260930.htm), [CMS, §422.514(h) FAQs, pp. 1–3](https://www.cms.gov/files/document/cy-2027-updates-514h-faqs-4-13-2026-clean.pdf), [Public Law 119-21, §§71107 and 71115–71120](https://www.govinfo.gov/content/pkg/PLAW-119publ21/html/PLAW-119publ21.htm)

Percent sequences run from fiscal 2027 through 2036. Scope is in USD millions. A scope sequence that ends early is zero thereafter.

| Driver | A | B | C |
|---|---|---|---|
| Medicaid yield change | 6, 5, 4.8, 4.4, 4, 3.8, 3.6, 3.4, 3.3, 3.2 | 5.5, 4.6, 4.4, 4, 3.7, 3.5, 3.4, 3.3, 3.2, 3.1 | 5.8, 4.9, 4.7, 4.2, 4, 3.7, 3.5, 3.3, 3.2, 3.15 |
| Medicaid volume change | −3, −1.5, −0.5, 0, 0.2, 0.25, 0.2, 0, −0.1, −0.15 | −4.7, −3.2, −2.8, −1.8, −1.2, −0.8, −0.65, −0.6, −0.6, −0.6 | −3, −1.5, −0.75, 0, 0, 0, −0.25, −0.35, −0.5, −0.55 |
| Medicaid scope | +1,150, +600, +1,200, +250 | +650, +350, −550, −450, −200 | +1,050, −3,900, −500, +250, +200 |
| Medicare yield change | 4.5, 4.5, 4, 3.8, 3.6, 3.4, 3.2, 3.1, 3, 3 | 4.2, 4.2, 3.8, 3.7, 3.5, 3.3, 3.1, 3, 2.9, 2.8 | 4.5, 4.2, 4, 3.8, 3.6, 3.4, 3.2, 3, 3, 2.9 |
| Medicare volume change | 4.5, 4, 3, 2.5, 2, 1.8, 1.5, 1, 0.7, 0.5 | 3.5, 3, 2.5, 2, 1.5, 1, 0.7, 0.5, 0.3, 0.2 | 4.5, −9, −3, 2, 1.4, 1, 0.6, 0.4, 0.3, 0.2 |
| Marketplace yield change | 15, 5, 4.5, 4, 3.8, 3.5, 3.4, 3.3, 3.2, 3.1 | 15, 5, 4.5, 4, 3.6, 3.5, 3.2, 3.1, 3, 2.9 | 15, 5, 4.5, 4, 3.6, 3.5, 3.2, 3.1, 3, 2.9 |
| Marketplace volume change | −45, 3, 3, 2, 1.5, 1, 0.5, 0.2, 0, 0 | −49, −1, 0, 0, 0, 0, −0.25, −0.25, −0.25, −0.25 | −45, 1, 1, 1, 0.5, 0.3, 0, 0, 0, 0 |

- **Medical margins and overhead, A–C.** Molina’s FY2023–25 operating margins were approximately 4.62%, 4.20% and 1.72%, and its trailing margin was 0.39% including the MAPD impairment. In A, 2027 absorbs launch and seasonality, 2028–29 gains from Medicaid rate repair and better Marketplace selection, 2030–31 benefits from contract maturity and spreading overhead, and 2032–36 gives back part of those gains as rates and claims converge. In B, continuing acuity and funding pressure keep the first four modeled margins near 1.1%. Overhead resizing then helps alongside slower deterioration in Medicaid. In C, the 2028 displacement creates stranded expenses, and 2029–31 resizing and better rate adequacy on retained business restore some margin. Later margins stay near that lower operating scale. These assumptions keep A’s mature Medicaid MCR between Molina’s FY2024 and FY2025 results, while B stays near the more strained 2026 level. The G&A ratios include sales, administration, software operating costs and SBC. Molina’s segment reporting supplies medical margin and shared costs, so a separate forecast sales or R&D line would require an unsupported allocation. [Molina, FY2025 Form 10-K, pp. 43–45 and 56, Note 16](https://www.sec.gov/Archives/edgar/data/1179929/000117992926000005/moh-20251231.htm), [Molina, September 2026 Form 10-Q, pp. 25 and 28–30](https://www.sec.gov/Archives/edgar/data/1179929/000117992926000045/moh-20260930.htm)

| Calendar cost ratio, percent | A | B | C |
|---|---|---|---|
| Medicaid MCR | 92.6, 91.8, 91.0, 90.8, 90.8, 90.9, 91.0, 91.05, 91.1, 91.15 | 92.9, 92.95, 93.0, 93.0, 92.9, 92.9, 92.85, 92.8, 92.8, 92.8 | 92.65, 92.3, 92.2, 92.1, 92.1, 92.12, 92.15, 92.17, 92.18, 92.2 |
| Medicare MCR | 91.7, 91.0, 90.4, 90.2, 90.2, 90.3, 90.4, 90.5, 90.55, 90.6 | 91.9, 91.7, 91.6, 91.5, 91.4, 91.4, 91.4, 91.4, 91.4, 91.4 | 91.7, 92.0, 91.8, 91.4, 91.25, 91.2, 91.2, 91.2, 91.2, 91.2 |
| Marketplace MCR | 90.8, 89.0, 88.0, 87.8, 87.8, 88.2, 88.5, 88.5, 88.6, 88.6 | 92, 91.2, 90.5, 90.2, 90.2, 90.2, 90.2, 90.2, 90.2, 90.2 | 91, 90, 89.6, 89.2, 89, 89, 89, 89, 89, 89 |
| G&A as a share of premium | 6.65, 6.60, 6.55, 6.54, 6.52, 6.53, 6.55, 6.56, 6.57, 6.58 | 6.69, 6.68, 6.69, 6.70, 6.68, 6.66, 6.64, 6.63, 6.63, 6.63 | 6.67, 7.14, 7.02, 6.92, 6.82, 6.77, 6.75, 6.75, 6.75, 6.75 |

- **Other revenue, pass-throughs and SBC, A–C.** Other service revenue is $92 million in calendar FY2027 and grows 2.5% annually, at an 89% service cost ratio. The FY2025 segment note reported $87 million of service revenue and $78 million of service cost. Premium taxes are 4.7% of premium on both sides of the income statement. SBC is included in G&A and projected at 0.24% of premium, close to the $105 million trailing charge on $41,588 million trailing premium. Operating investment yield on opening cash and investments is **4.4%, 4.3%, 4.2%, 4.1%, then 4.0%** through period 10, based on the recent portfolio income and a lower mature yield. Excess assets earn zero in the forecast. [Molina, FY2025 Form 10-K, pp. 46–47 and Note 16](https://www.sec.gov/Archives/edgar/data/1179929/000117992926000005/moh-20251231.htm), [Molina, September 2026 Form 10-Q, pp. 3 and 6, Notes 4–5 and pp. 24–25](https://www.sec.gov/Archives/edgar/data/1179929/000117992926000045/moh-20260930.htm)

### Capital, financing and tax

- **Operating balance, excess assets and debt, A–C.** I retain a **$300 million** parent liquidity buffer from the reported $608 million for approximately $213 million annual opening interest and parent administration and volatility. The resulting $308 million is the only excess asset credited. Subsidiary liquidity and restricted investments remain operating. The model treats medical claims, government settlements and advance premiums as operating funding against operating assets. Operating leases and any benefit-plan accruals are operating, with no material pension balance separately identified. Finance leases are financing, including $179 million reported noncurrent and an estimated $25 million current using the year-end note. This brings financing debt to $3,975 million. Invested capital is debt plus $4,155 million book equity less excess, or $7,822 million. [Molina, September 2026 Form 10-Q, p. 4, Note 7 and pp. 30–34](https://www.sec.gov/Archives/edgar/data/1179929/000117992926000045/moh-20260930.htm), [Molina, FY2025 Form 10-K, Note 8](https://www.sec.gov/Archives/edgar/data/1179929/000117992926000005/moh-20251231.htm)
- **Net working capital, A–C.** Receivables $3,359 million, prepaids $576 million, government balances $1,141 million, operating accrued liabilities $1,158 million and deferred revenue $82 million each scale from a $42,000 million premium base. Opening claims payable is $4,988 million. Required liquidity and claims payable use the ratios below. Liquidity includes restricted investments scaled in the pool. This captures insurance float, growth capital and working capital together. It allows settlement balances to normalize without repeating the historical large annual cash swings as a fixed expense. B and C hold more liquidity per dollar of premium while settlements and statutory capital remain less flexible. [Molina, September 2026 Form 10-Q, p. 4, Note 6 and pp. 30–34](https://www.sec.gov/Archives/edgar/data/1179929/000117992926000045/moh-20260930.htm)
- **Capex, amortization and other reinvestment, A–C.** Molina’s annual cash capex was $84–101 million in FY2023–25 and included software. FY2025 added $16 million of finance-lease right-of-use assets. Forecast capex includes cash-equivalent replacement for equipment, software and leased assets. Forecast tangible D&A includes software and lease amortization. Acquired-intangible D&A is **$28, $24, $22, $20, $17, $15, $13, $11, $10 and $9 million** in calendar FY2027–36. It starts below the pre-impairment schedule following the 2026 MAPD write-down. Goodwill is carried at book less finite-life amortization of the combined line. C’s potential goodwill impairment would be noncash and has no separate recovery benefit. I budget zero acquisitions and standalone intangible purchases. Bid and start-up expenses are in G&A and claims, and regulatory funding is in working capital. This assumes growth through contracts and existing operations. An acquisition would require incremental outlay, with corresponding cash flows and capital needs. [Molina, FY2025 Form 10-K, p. 59 and Notes 4, 7–9](https://www.sec.gov/Archives/edgar/data/1179929/000117992926000005/moh-20251231.htm), [Molina, September 2026 Form 10-Q, p. 25](https://www.sec.gov/Archives/edgar/data/1179929/000117992926000045/moh-20260930.htm)
- **Financing, A–C.** Net borrowing is \(L\) times net investment. The rates below apply to opening debt, with refinancing reflected in subsequent opening-rate steps as the notes mature. Starting 5.35% gives $212.7 million interest, near $213 million trailing. Mature rates use the market credit cost as a check. Treasury’s November 30 five-year yield was 4.76%, and the latest available ICE BofA BB spread was 2.19% on November 27. Molina’s disclosed downgrade and weaker downside cash generation support higher costs in B and C. Modeled incremental debt by period 4 is about $686 million A, $313 million B and $284 million C, within the $1,250 million existing facility limit before ordinary refinancing. Minimum modeled annual coverage, using EBIT plus D&A and SBC over interest, is **4.32× / 3.02× / 3.65×**. The agreement uses cash interest, permitted adjustments and fiscal-quarter measurements. The proximity to 3.00× in B makes its funding capacity particularly sensitive to claims and settlement timing. Renewal of capacity after 2030 and actual subsidiary dividends remain judgments. [Molina, September 2026 Form 10-Q, Note 7 and pp. 32–34](https://www.sec.gov/Archives/edgar/data/1179929/000117992926000045/moh-20260930.htm), [Molina Credit Agreement, defined terms and §§6.1–6.2](https://www.sec.gov/Archives/edgar/data/1179929/000143774925035866/ex_891066.htm), [February 2026 amendment, §2](https://www.sec.gov/Archives/edgar/data/1179929/000143774926003384/ex_917742.htm), [U.S. Treasury, November 30 5-year column](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?type=daily_treasury_yield_curve&field_tdr_date_value_month=202611), [ICE BofA BB US High Yield OAS via FRED, November 27 observation](https://fred.stlouisfed.org/data/BAMLH0A1HYBB)

For capex and tangible D&A, sequences apply to fiscal years 2027–36 and are blended into November periods. Liquidity, claims payable and debt-cost ratios apply to model periods 1–10. All entries are percentages.

| Capital input | A | B | C |
|---|---|---|---|
| Operating liquidity / premium | 20.60, 20.65, 20.60, 20.55, 20.50, 20.45, 20.40, 20.35, 20.30, 20.30 | 20.85, 21.00, 21.10, 21.15, 21.10, 21.00, 20.95, 20.90, 20.85, 20.85 | 20.65, 21.15, 21.30, 21.20, 21.05, 20.95, 20.90, 20.90, 20.90, 20.90 |
| Claims payable / premium | 11.90, then 11.95 | 11.90, 11.95, 12.00, then 12.05 | 11.90, 12.15, 12.05, 11.95, then 11.90 |
| Capex / premium | 0.26, 0.27, 0.28, 0.28, 0.28, 0.275, then 0.27 | 0.25, 0.25, then 0.24 | 0.26, then 0.25 |
| Tangible D&A / premium | 0.265, 0.265, 0.26, 0.26, 0.26, 0.258, then 0.255 | 0.26, 0.26, 0.255, 0.25, 0.245, 0.24, 0.237, then 0.235 | 0.265, 0.27, 0.27, 0.265, 0.26, 0.255, then 0.25 |
| Opening financing cost | 5.35, 5.35, 5.72, 5.74, 6.20, 6.35, then 6.75 | 5.35, 5.35, 5.88, 5.90, 6.36, 6.62, then 7.25 | 5.35, 5.35, 6.00, 6.05, 6.55, 6.85, then 7.50 |

- **Tax, A–C.** I use **25.5%** on positive pretax income with no immediate benefit on losses. The federal statutory rate is 21%. Reported effective rates were 25.5% in FY2023, 25.8% in FY2024, 19.8% in FY2025 and 35.2% for nine months 2026. Derived cash taxes as a share of pretax income were 27.7%, 23.9% and 46.7% in FY2023–25. The FY2025 cash figure includes purchases of transferable credits and reflects timing. At FY2025 year-end Molina reported $122 million of state and $7 million of foreign loss carryforwards, $5 million of foreign tax credit carryovers and a $19 million deferred-tax valuation allowance. Usability by jurisdiction was unverified, so the model assigns zero incremental forecast cash benefit to those items and holds the opening net deferred tax asset within operating capital. [Molina, FY2025 Form 10-K, Note 12, pp. 79–80](https://www.sec.gov/Archives/edgar/data/1179929/000117992926000005/moh-20251231.htm), [Molina, September 2026 Form 10-Q, p. 26](https://www.sec.gov/Archives/edgar/data/1179929/000117992926000045/moh-20260930.htm)
- **Past returns and terminal growth, A–C.** Historical ROIC uses EBIT net of estimated income on excess parent assets, taxed at 25.5%, over average invested capital. Invested capital at December 2022, 2023, 2024 and 2025 and September 2025 and 2026 was **$5,302 / $6,179 / $7,492 / $8,044 / $8,068 / $7,822 million**, respectively. The resulting returns were **20.2% FY2023, 18.5% FY2024, 7.5% FY2025 and 1.5% trailing**, or **2.4% trailing** before the impairment alone. The historical swing supports distinguishing favorable rate cycles from the sustainable marginal return. Period-10 capex is 0.27%, 0.24% and 0.25% of premium, respectively, with modest net tangible investment and software replacement. I use **3.0% perpetual nominal growth in A** and **2.5% in B and C**, against the Fed’s 2.0% longer-run PCE benchmark, allowing modest real growth from retained managed care and integrated duals. None of the weighed outcomes establishes a moat beyond period 10. \(R\) therefore equals \(r\) for all three. [Molina, FY2023 Form 10-K, balance sheet, lease note and MD&A Liquidity](https://www.sec.gov/Archives/edgar/data/1179929/000117992924000033/moh-20231231.htm), [Molina, FY2025 Form 10-K, pp. 46, 56–57 and Note 8](https://www.sec.gov/Archives/edgar/data/1179929/000117992926000005/moh-20251231.htm), [Molina, September 2025 Form 10-Q, pp. 4 and 30](https://www.sec.gov/Archives/edgar/data/1179929/000117992925000128/moh-20250930.htm), [Federal Reserve, September 2026 Summary of Economic Projections, Table 1](https://www.federalreserve.gov/monetarypolicy/fomcprojtabl20260916.htm)

## Persistence

| ID | Period-10 operating margin | What the margin rests on | Moat beyond period 10 | Return on new capital \(R\) | Benchmark or peer for \(R\) |
|---|---:|---|---|---:|---|
| A | 2.83% | Medicaid MCR near 91.15%, mature duals, repriced Marketplace and G&A near 6.58% of premium. Rebids and rate resets erode some of the recovery after period 5. | None established | 9.34% | None at \(r\) |
| B | 1.40% | Medicaid MCR near 92.8%. Lower funded volume limits operating leverage even after G&A declines to about 6.63% of premium. | None established | 9.34% | None at \(r\) |
| C | 1.79% | Retained Medicaid MCR near 92.2% and G&A around 6.75% of premium after resizing the smaller platform. | None established | 9.34% | None at \(r\) |

## Sensitivities

The discount-rate tests use 8.34% and 10.34% throughout and set terminal \(R\) to the tested \(r\). The borrowing test sets net borrowing to zero and refinances existing principal. The ratio test holds period-5 operating margin, D&A, capex and operating working-capital ratios for periods 6–10, with the original revenue paths. Period 5 is the modeled point before mature ratios take over.

| ID | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at the pre-fade year |
|---|---:|---:|---:|---:|
| A | $271.81 | $203.33 | $196.24 | $259.36 |
| B | $69.71 | $53.90 | $48.52 | $51.10 |
| C | $107.27 | $82.38 | $78.15 | $90.21 |
| D | $0.00 | $0.00 | $0.00 | N/A |

## Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| A | Rate Realignment | 0.55 | $232.88 |
| B | Funding Reset | 0.25 | $60.84 |
| C | Contract Displacement | 0.15 | $93.25 |
| D | Financial Restructuring | 0.05 | $0.00 |
| **Total** | **Probability-weighted value** | **1.00** | **$157.28** |