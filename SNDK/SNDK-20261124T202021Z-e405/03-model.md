# SNDK model

**Constants —** `r = 9.33% = 4.92%` nominal 10-year Treasury par yield dated 2026-11-23 ([U.S. Treasury, Daily Treasury Par Yield Curve Rates, 2026 table, 11/23/2026 row, 10-year column](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value=2026&type=daily_treasury_yield_curve)) `+ 4.41%` implied U.S. equity risk premium dated 2026-11-01 ([Aswath Damodaran, Equity Risk Premiums, trailing 12 months with adjusted payout](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm)); valuation date `2026-11-24`; diluted shares `1,208 million` post-split; excess assets `$4,195.6 million`; debt share `L = 0.00%`; units are nominal USD millions except percentages and post-split per-share dollars. Sources retrieved 2026-11-24.

The reproducible calculation is in [03-model-dcf.ps1](C:/Users/Dylan/projects/company-reports/SNDK/SNDK-20261124T202021Z-e405/workings/03-model-dcf.ps1). It uses `[decimal]` throughout, builds discount factors by repeated division, first verifies `1.1 + 2.2 = 3.3`, and verifies that every forecast balance sheet balances and probabilities sum to one.

## Model conventions

- Each period ends on November 24. Period 1 therefore combines about 42% of Q2 FY2027, all of Q3 and Q4 FY2027, all of Q1 FY2028, and about 58% of Q2 FY2028.
- `Core OpEx` excludes SBC. SBC remains an operating expense and is never added back.
- Interest and net borrowing are zero in every going-concern schedule because funded debt was zero on October 2, 2026. The $1.5 billion revolver was undrawn; the former term loan had been repaid in full. ([Sandisk, FY2027 Q1 Form 10-Q, Note 8, pp. 18–19](https://www.sec.gov/Archives/edgar/data/2023554/000162828026068601/sndk-20261002.htm))
- Owner cash flow is `net income + D&A − capex − working-capital investment − other reinvestment + net borrowing`.
- Normalized net income excludes Nanya mark-to-market gains and interest earned by excess assets. Taxes are charged on normalized operating income.
- Operating leases, refund liabilities, contract liabilities, tax balances, Flash Ventures funding and purchase commitments are operating. The revolver and any hypothetical unsecured borrowing would be financing. No material pension liability was disclosed.
- The operating balance sheet excludes cash and Nanya. Owner capital is the financing-side balancing account. Negative owner cash flow is funded by owners without issuing shares.
- All schedule figures below are **derived** from the stated assumptions. Minor apparent differences are rounding; the script retains full decimals.

## W1 — Contracted Platform, probability 0.25

This outcome extends the contracted, allocation-disciplined platform identified by the weigh stage. Period-1 revenue of $52.0 billion is 4.8% above the Q2 guidance midpoint annualized, principally through continued Datacenter expansion. The operating margin fades from 77.3% to 35.0%, below TSMC’s 2024–2025 operating margins but above an ordinary unprotected NAND producer.

### Income and owner cash flow

| P / end date | Datacenter | Edge | Consumer | Revenue | Gross profit | Core OpEx | SBC | Operating income | Tax | Net income | D&A | Capex | Δ working capital | Other reinvestment | Owner cash flow | Discount factor | PV cash flow |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 / 2027-11-24 | 27,000.0 | 23,000.0 | 2,000.0 | 52,000.0 | 43,160.0 | 2,340.0 | 624.0 | 40,196.0 | 5,748.0 | 34,448.0 | 416.0 | 624.0 | 1,687.0 | 2,080.0 | 30,473.0 | 0.914662 | 27,872.5 |
| 2 / 2028-11-24 | 31,860.0 | 24,840.0 | 2,060.0 | 58,760.0 | 46,420.4 | 2,938.0 | 705.1 | 42,777.3 | 6,416.6 | 36,360.7 | 528.8 | 881.4 | 676.0 | 2,644.2 | 32,687.9 | 0.836607 | 27,346.9 |
| 3 / 2029-11-24 | 36,639.0 | 26,578.8 | 2,121.8 | 65,339.6 | 49,004.7 | 3,593.7 | 751.4 | 44,659.6 | 7,368.8 | 37,290.8 | 653.4 | 1,176.1 | 984.7 | 2,940.3 | 32,843.1 | 0.765212 | 25,132.0 |
| 4 / 2030-11-24 | 41,035.7 | 28,173.5 | 2,185.5 | 71,394.7 | 48,548.4 | 4,283.7 | 785.3 | 43,479.3 | 7,826.3 | 35,653.1 | 856.7 | 1,570.7 | 992.8 | 2,855.8 | 31,090.6 | 0.699911 | 21,760.6 |
| 5 / 2031-11-24 | 45,139.2 | 29,582.2 | 2,251.0 | 76,972.5 | 46,953.2 | 5,003.2 | 808.2 | 41,141.8 | 7,816.9 | 33,324.8 | 1,077.6 | 1,924.3 | 998.4 | 2,694.0 | 28,785.7 | 0.640182 | 18,428.1 |
| 6 / 2032-11-24 | 48,750.4 | 30,913.4 | 2,318.5 | 81,982.3 | 45,090.3 | 5,738.8 | 819.8 | 38,531.7 | 7,706.3 | 30,825.4 | 1,311.7 | 2,213.5 | 986.0 | 2,459.5 | 26,478.0 | 0.585550 | 15,504.2 |
| 7 / 2033-11-24 | 51,675.4 | 32,149.9 | 2,388.1 | 86,213.5 | 43,106.7 | 6,466.0 | 862.1 | 35,778.6 | 7,155.7 | 28,622.9 | 1,551.8 | 2,327.8 | 507.7 | 2,155.3 | 25,183.9 | 0.535580 | 13,488.0 |
| 8 / 2034-11-24 | 54,259.2 | 33,275.2 | 2,459.7 | 89,994.1 | 42,297.2 | 7,199.5 | 899.9 | 34,197.8 | 6,839.6 | 27,358.2 | 1,709.9 | 2,339.8 | 453.7 | 1,979.9 | 24,294.7 | 0.489875 | 11,901.4 |
| 9 / 2035-11-24 | 56,429.5 | 34,356.6 | 2,533.5 | 93,319.7 | 42,927.1 | 7,932.2 | 933.2 | 34,061.7 | 6,812.3 | 27,249.4 | 1,866.4 | 2,333.0 | 399.1 | 1,866.4 | 24,517.3 | 0.448070 | 10,985.5 |
| 10 / 2036-11-24 | 58,404.6 | 35,387.3 | 2,609.5 | 96,401.5 | 43,380.7 | 8,676.1 | 964.0 | 33,740.5 | 6,748.1 | 26,992.4 | 1,928.0 | 2,410.0 | 369.8 | 1,928.0 | 24,212.6 | 0.409833 | 9,923.1 |

### Operating balance sheet

| P | Operating current assets | Operating current liabilities | NWC | Net PP&E | Other operating assets | Goodwill | Noncurrent operating liabilities | Debt | Owner capital | Check |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 15,600.0 | 10,400.0 | 5,200.0 | 913.0 | 4,532.0 | 4,995.0 | 525.0 | 0.0 | 15,115.0 | 0.0 |
| 2 | 17,628.0 | 11,752.0 | 5,876.0 | 1,265.6 | 7,176.2 | 4,995.0 | 525.0 | 0.0 | 18,787.8 | 0.0 |
| 3 | 19,601.9 | 12,741.2 | 6,860.7 | 1,788.3 | 10,116.5 | 4,995.0 | 525.0 | 0.0 | 23,235.4 | 0.0 |
| 4 | 21,418.4 | 13,565.0 | 7,853.4 | 2,502.2 | 12,972.3 | 4,995.0 | 525.0 | 0.0 | 27,797.9 | 0.0 |
| 5 | 23,091.7 | 14,239.9 | 8,851.8 | 3,348.9 | 15,666.3 | 4,995.0 | 525.0 | 0.0 | 32,337.1 | 0.0 |
| 6 | 24,594.7 | 14,756.8 | 9,837.9 | 4,250.7 | 18,125.8 | 4,995.0 | 525.0 | 0.0 | 36,684.4 | 0.0 |
| 7 | 25,001.9 | 14,656.3 | 10,345.6 | 5,026.6 | 20,281.1 | 4,995.0 | 525.0 | 0.0 | 40,123.4 | 0.0 |
| 8 | 26,098.3 | 15,299.0 | 10,799.3 | 5,656.6 | 22,261.0 | 4,995.0 | 525.0 | 0.0 | 43,186.9 | 0.0 |
| 9 | 27,062.7 | 15,864.4 | 11,198.4 | 6,123.2 | 24,127.4 | 4,995.0 | 525.0 | 0.0 | 45,918.9 | 0.0 |
| 10 | 27,956.4 | 16,388.2 | 11,568.2 | 6,605.2 | 26,055.4 | 4,995.0 | 525.0 | 0.0 | 48,698.8 | 0.0 |

**Value:** PV of periods 1–10 is $182,342.2 million. Period-11 NOPAT is $27,802.2 million; reinvestment is $5,560.4 million, or 20.00% of NOPAT; owner cash flow is $22,241.7 million; terminal value is $351,370.4 million and its PV is $144,003.0 million. Adding $4,195.6 million excess assets gives equity value of $330,540.9 million, or **$273.63 per share**.

## W2 — Cycle Normalizes, probability 0.45

This is a conventional NAND cycle: current pricing and product mix fade, Edge contracts during the downturn, and Datacenter eventually resumes moderate growth. The period-10 operating margin is 20%, below Micron’s FY2025 26.1% margin to reflect Sandisk’s narrower NAND exposure and absence of a terminal moat.

### Income and owner cash flow

| P / end date | Datacenter | Edge | Consumer | Revenue | Gross profit | Core OpEx | SBC | Operating income | Tax | Net income | D&A | Capex | Δ working capital | Other reinvestment | Owner cash flow | Discount factor | PV cash flow |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 / 2027-11-24 | 25,000.0 | 23,000.0 | 2,000.0 | 50,000.0 | 41,250.0 | 2,250.0 | 600.0 | 38,400.0 | 5,491.2 | 32,908.8 | 400.0 | 600.0 | 2,487.0 | 2,000.0 | 28,221.8 | 0.914662 | 25,813.4 |
| 2 / 2028-11-24 | 27,500.0 | 21,850.0 | 2,000.0 | 51,350.0 | 35,945.0 | 2,567.5 | 616.2 | 32,761.3 | 4,914.2 | 27,847.1 | 513.5 | 924.3 | 418.8 | 2,567.5 | 24,450.1 | 0.836607 | 20,455.1 |
| 3 / 2029-11-24 | 28,875.0 | 19,665.0 | 1,900.0 | 50,440.0 | 25,220.0 | 3,026.4 | 580.1 | 21,613.5 | 3,566.2 | 18,047.3 | 605.3 | 1,109.7 | 138.5 | 2,522.0 | 14,882.5 | 0.765212 | 11,388.2 |
| 4 / 2030-11-24 | 28,875.0 | 16,715.3 | 1,710.0 | 47,300.3 | 14,190.1 | 3,311.0 | 520.3 | 10,358.8 | 1,864.6 | 8,494.2 | 662.2 | 1,324.4 | 64.8 | 2,128.5 | 5,638.6 | 0.699911 | 3,946.5 |
| 5 / 2031-11-24 | 30,318.8 | 16,715.3 | 1,710.0 | 48,744.0 | 12,186.0 | 3,899.5 | 487.4 | 7,799.0 | 1,481.8 | 6,317.2 | 779.9 | 1,462.3 | 202.1 | 1,949.8 | 3,482.9 | 0.640182 | 2,229.7 |
| 6 / 2032-11-24 | 32,137.9 | 17,216.7 | 1,744.2 | 51,098.8 | 13,796.7 | 3,832.4 | 511.0 | 9,453.3 | 1,890.7 | 7,562.6 | 919.8 | 1,533.0 | 74.2 | 1,788.5 | 5,086.8 | 0.585550 | 2,978.6 |
| 7 / 2033-11-24 | 33,744.8 | 17,905.4 | 1,796.5 | 53,446.7 | 14,965.1 | 3,741.3 | 534.5 | 10,689.3 | 2,137.9 | 8,551.5 | 1,068.9 | 1,496.5 | 49.7 | 1,603.4 | 6,470.8 | 0.535580 | 3,465.6 |
| 8 / 2034-11-24 | 35,094.6 | 18,621.6 | 1,850.4 | 55,566.6 | 15,558.6 | 3,611.8 | 555.7 | 11,391.1 | 2,278.2 | 9,112.9 | 1,111.3 | 1,444.7 | -2.2 | 1,389.2 | 7,392.6 | 0.489875 | 3,621.4 |
| 9 / 2035-11-24 | 36,322.9 | 19,273.3 | 1,905.9 | 57,502.2 | 16,100.6 | 3,565.1 | 575.0 | 11,960.4 | 2,392.1 | 9,568.4 | 1,150.0 | 1,437.6 | -45.6 | 1,265.0 | 8,061.4 | 0.448070 | 3,612.1 |
| 10 / 2036-11-24 | 37,412.6 | 19,851.5 | 1,963.1 | 59,227.2 | 15,991.3 | 3,553.6 | 592.3 | 11,845.4 | 2,369.1 | 9,476.4 | 1,184.5 | 1,480.7 | 207.0 | 1,184.5 | 7,788.7 | 0.409833 | 3,192.0 |

### Operating balance sheet

| P | Operating current assets | Operating current liabilities | NWC | Net PP&E | Other operating assets | Goodwill | Noncurrent operating liabilities | Debt | Owner capital | Check |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 16,000.0 | 10,000.0 | 6,000.0 | 905.0 | 4,452.0 | 4,995.0 | 525.0 | 0.0 | 15,827.0 | 0.0 |
| 2 | 16,688.8 | 10,270.0 | 6,418.8 | 1,315.8 | 7,019.5 | 4,995.0 | 525.0 | 0.0 | 19,224.1 | 0.0 |
| 3 | 16,645.2 | 10,088.0 | 6,557.2 | 1,820.2 | 9,541.5 | 4,995.0 | 525.0 | 0.0 | 22,388.9 | 0.0 |
| 4 | 16,082.1 | 9,460.1 | 6,622.0 | 2,482.4 | 11,670.0 | 4,995.0 | 525.0 | 0.0 | 25,244.4 | 0.0 |
| 5 | 16,573.0 | 9,748.8 | 6,824.2 | 3,164.8 | 13,619.8 | 4,995.0 | 525.0 | 0.0 | 28,078.8 | 0.0 |
| 6 | 16,862.6 | 9,964.3 | 6,898.3 | 3,778.0 | 15,408.2 | 4,995.0 | 525.0 | 0.0 | 30,554.6 | 0.0 |
| 7 | 17,102.9 | 10,154.9 | 6,948.1 | 4,205.6 | 17,011.6 | 4,995.0 | 525.0 | 0.0 | 32,635.3 | 0.0 |
| 8 | 17,225.6 | 10,279.8 | 6,945.8 | 4,539.0 | 18,400.8 | 4,995.0 | 525.0 | 0.0 | 34,355.6 | 0.0 |
| 9 | 17,250.6 | 10,350.4 | 6,900.3 | 4,826.5 | 19,665.8 | 4,995.0 | 525.0 | 0.0 | 35,862.6 | 0.0 |
| 10 | 17,768.2 | 10,660.9 | 7,107.3 | 5,122.6 | 20,850.4 | 4,995.0 | 525.0 | 0.0 | 37,550.3 | 0.0 |

**Value:** PV of periods 1–10 is $80,702.7 million. Period-11 NOPAT is $9,760.6 million; reinvestment is $3,138.5 million, or 32.15% of NOPAT; owner cash flow is $6,622.2 million; terminal value is $104,615.7 million and its PV is $42,874.9 million. Adding excess assets gives equity value of $127,773.2 million, or **$105.77 per share**.

## W3 — HBF Platform, probability 0.10

The HBF path initially incurs higher R&D, capacity and joint-venture investment, then produces a faster Datacenter ramp. Its 40% terminal operating margin remains below TSMC’s 2024–2025 result and assumes the strategic-position and know-how moats identified by the weigh stage remain effective beyond period 10.

### Income and owner cash flow

| P / end date | Datacenter | Edge | Consumer | Revenue | Gross profit | Core OpEx | SBC | Operating income | Tax | Net income | D&A | Capex | Δ working capital | Other reinvestment | Owner cash flow | Discount factor | PV cash flow |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 / 2027-11-24 | 25,000.0 | 23,000.0 | 2,000.0 | 50,000.0 | 41,250.0 | 2,500.0 | 750.0 | 38,000.0 | 5,434.0 | 32,566.0 | 400.0 | 750.0 | 2,487.0 | 2,500.0 | 27,229.0 | 0.914662 | 24,905.3 |
| 2 / 2028-11-24 | 27,000.0 | 22,310.0 | 2,000.0 | 51,310.0 | 35,917.0 | 3,078.6 | 769.7 | 32,068.8 | 4,810.3 | 27,258.4 | 513.1 | 1,128.8 | 413.8 | 3,078.6 | 23,150.4 | 0.836607 | 19,367.8 |
| 3 / 2029-11-24 | 31,860.0 | 22,310.0 | 2,000.0 | 56,170.0 | 35,948.8 | 4,212.8 | 842.6 | 30,893.5 | 5,097.4 | 25,796.1 | 674.0 | 1,685.1 | 888.4 | 3,931.9 | 19,964.8 | 0.765212 | 15,277.3 |
| 4 / 2030-11-24 | 39,825.0 | 22,979.3 | 2,040.0 | 64,844.3 | 38,906.6 | 5,511.8 | 972.7 | 32,422.2 | 5,836.0 | 26,586.2 | 972.7 | 2,593.8 | 1,127.7 | 4,539.1 | 19,298.3 | 0.699911 | 13,507.1 |
| 5 / 2031-11-24 | 48,586.5 | 23,898.5 | 2,080.8 | 74,565.8 | 43,248.1 | 6,710.9 | 1,043.9 | 35,493.3 | 6,743.7 | 28,749.6 | 1,342.2 | 3,728.3 | 891.0 | 4,473.9 | 20,998.6 | 0.640182 | 13,442.9 |
| 6 / 2032-11-24 | 55,874.5 | 25,093.4 | 2,132.8 | 83,100.7 | 46,536.4 | 7,894.6 | 1,080.3 | 37,561.5 | 7,512.3 | 30,049.2 | 1,662.0 | 4,155.0 | 651.4 | 4,155.0 | 22,749.8 | 0.585550 | 13,321.1 |
| 7 / 2033-11-24 | 61,461.9 | 26,348.1 | 2,196.8 | 90,006.8 | 48,603.7 | 9,000.7 | 1,080.1 | 38,522.9 | 7,704.6 | 30,818.3 | 1,980.1 | 4,050.3 | 378.7 | 3,600.3 | 24,769.2 | 0.535580 | 13,265.9 |
| 8 / 2034-11-24 | 65,764.3 | 27,402.0 | 2,262.7 | 95,429.0 | 50,577.3 | 9,542.9 | 1,049.7 | 39,984.7 | 7,996.9 | 31,987.8 | 2,194.9 | 3,817.2 | 146.4 | 3,340.0 | 26,879.1 | 0.489875 | 13,167.4 |
| 9 / 2035-11-24 | 69,052.5 | 28,361.1 | 2,330.6 | 99,744.1 | 51,866.9 | 9,974.4 | 997.4 | 40,895.1 | 8,179.0 | 32,716.1 | 2,393.9 | 3,491.0 | -24.1 | 2,992.3 | 28,650.6 | 0.448070 | 12,837.5 |
| 10 / 2036-11-24 | 71,814.6 | 29,211.9 | 2,400.5 | 103,427.0 | 52,747.8 | 10,342.7 | 1,034.3 | 41,370.8 | 8,274.2 | 33,096.6 | 2,585.7 | 3,102.8 | -130.4 | 2,585.7 | 30,124.3 | 0.409833 | 12,345.9 |

### Operating balance sheet

| P | Operating current assets | Operating current liabilities | NWC | Net PP&E | Other operating assets | Goodwill | Noncurrent operating liabilities | Debt | Owner capital | Check |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 16,000.0 | 10,000.0 | 6,000.0 | 1,055.0 | 4,952.0 | 4,995.0 | 525.0 | 0.0 | 16,477.0 | 0.0 |
| 2 | 16,419.2 | 10,005.5 | 6,413.8 | 1,670.7 | 8,030.6 | 4,995.0 | 525.0 | 0.0 | 20,585.1 | 0.0 |
| 3 | 17,974.4 | 10,672.3 | 7,302.1 | 2,681.8 | 11,962.5 | 4,995.0 | 525.0 | 0.0 | 26,416.4 | 0.0 |
| 4 | 20,101.7 | 11,672.0 | 8,429.8 | 4,302.9 | 16,501.6 | 4,995.0 | 525.0 | 0.0 | 33,704.2 | 0.0 |
| 5 | 22,369.7 | 13,049.0 | 9,320.7 | 6,689.0 | 20,975.5 | 4,995.0 | 525.0 | 0.0 | 41,455.3 | 0.0 |
| 6 | 24,930.2 | 14,958.1 | 9,972.1 | 9,182.0 | 25,130.6 | 4,995.0 | 525.0 | 0.0 | 48,754.7 | 0.0 |
| 7 | 26,102.0 | 15,751.2 | 10,350.8 | 11,252.2 | 28,730.9 | 4,995.0 | 525.0 | 0.0 | 54,803.8 | 0.0 |
| 8 | 27,674.4 | 17,177.2 | 10,497.2 | 12,874.5 | 32,070.9 | 4,995.0 | 525.0 | 0.0 | 59,912.5 | 0.0 |
| 9 | 27,928.4 | 17,455.2 | 10,473.1 | 13,971.6 | 35,063.2 | 4,995.0 | 525.0 | 0.0 | 63,978.0 | 0.0 |
| 10 | 28,959.6 | 18,616.9 | 10,342.7 | 14,488.8 | 37,648.9 | 4,995.0 | 525.0 | 0.0 | 66,950.3 | 0.0 |

**Value:** PV of periods 1–10 is $151,438.1 million. Period-11 NOPAT is $34,089.5 million; reinvestment is $6,817.9 million, or 20.00% of NOPAT; owner cash flow is $27,271.6 million; terminal value is $430,831.3 million and its PV is $176,568.7 million. Adding excess assets gives equity value of $332,202.5 million, or **$275.00 per share**.

## W4 — Moat Erosion, probability 0.15

This path assumes long-term contracts fail to preserve economics and customer or supplier bargaining power takes the current margin. Datacenter and Edge contract sharply before the business stabilizes at an 8% operating margin, near the normalized mid-single-digit FY2025 result after reversing the noncash goodwill impairment.

### Income and owner cash flow

| P / end date | Datacenter | Edge | Consumer | Revenue | Gross profit | Core OpEx | SBC | Operating income | Tax | Net income | D&A | Capex | Δ working capital | Other reinvestment | Owner cash flow | Discount factor | PV cash flow |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 / 2027-11-24 | 17,000.0 | 21,000.0 | 2,000.0 | 40,000.0 | 24,000.0 | 2,800.0 | 560.0 | 20,640.0 | 2,951.5 | 17,688.5 | 320.0 | 400.0 | 2,087.0 | 1,600.0 | 13,921.5 | 0.914662 | 12,733.4 |
| 2 / 2028-11-24 | 12,750.0 | 16,800.0 | 1,800.0 | 31,350.0 | 10,972.5 | 3,135.0 | 470.3 | 7,367.3 | 1,105.1 | 6,262.2 | 376.2 | 470.3 | 670.0 | 1,881.0 | 3,617.1 | 0.836607 | 3,026.1 |
| 3 / 2029-11-24 | 10,200.0 | 14,280.0 | 1,620.0 | 26,100.0 | 3,915.0 | 3,393.0 | 391.5 | 130.5 | 21.5 | 109.0 | 469.8 | 522.0 | 516.0 | 1,566.0 | -2,025.2 | 0.765212 | -1,549.7 |
| 4 / 2030-11-24 | 9,690.0 | 13,566.0 | 1,539.0 | 24,795.0 | 2,975.4 | 2,975.4 | 297.5 | -297.5 | 0.0 | -297.5 | 495.9 | 446.3 | 156.6 | 1,239.8 | -1,644.3 | 0.699911 | -1,150.9 |
| 5 / 2031-11-24 | 9,883.8 | 13,837.3 | 1,539.0 | 25,260.1 | 4,546.8 | 2,652.3 | 277.9 | 1,616.6 | 250.6 | 1,366.0 | 505.2 | 505.2 | -627.6 | 1,010.4 | 983.2 | 0.640182 | 629.4 |
| 6 / 2032-11-24 | 10,279.2 | 14,252.4 | 1,569.8 | 26,101.4 | 5,220.3 | 2,610.1 | 261.0 | 2,349.1 | 469.8 | 1,879.3 | 522.0 | 574.2 | -572.7 | 913.5 | 1,486.3 | 0.585550 | 870.3 |
| 7 / 2033-11-24 | 10,793.1 | 14,822.5 | 1,616.9 | 27,232.5 | 5,718.8 | 2,723.3 | 272.3 | 2,723.3 | 544.7 | 2,178.6 | 544.7 | 626.3 | -295.8 | 817.0 | 1,575.7 | 0.535580 | 843.9 |
| 8 / 2034-11-24 | 11,224.8 | 15,415.4 | 1,665.4 | 28,305.7 | 5,661.1 | 2,972.1 | 283.1 | 2,406.0 | 481.2 | 1,924.8 | 566.1 | 679.3 | -351.5 | 707.6 | 1,455.4 | 0.489875 | 713.0 |
| 9 / 2035-11-24 | 11,617.7 | 15,955.0 | 1,715.3 | 29,288.0 | 5,711.2 | 2,928.8 | 292.9 | 2,489.5 | 497.9 | 1,991.6 | 585.8 | 732.2 | -408.9 | 585.8 | 1,668.3 | 0.448070 | 747.5 |
| 10 / 2036-11-24 | 11,966.2 | 16,433.6 | 1,766.8 | 30,166.7 | 5,731.7 | 3,016.7 | 301.7 | 2,413.3 | 482.7 | 1,930.7 | 603.3 | 754.2 | -161.1 | 603.3 | 1,337.6 | 0.409833 | 548.2 |

### Operating balance sheet

| P | Operating current assets | Operating current liabilities | NWC | Net PP&E | Other operating assets | Goodwill | Noncurrent operating liabilities | Debt | Owner capital | Check |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 14,000.0 | 8,400.0 | 5,600.0 | 785.0 | 4,052.0 | 4,995.0 | 525.0 | 0.0 | 14,907.0 | 0.0 |
| 2 | 11,599.5 | 5,329.5 | 6,270.0 | 879.1 | 5,933.0 | 4,995.0 | 525.0 | 0.0 | 17,552.1 | 0.0 |
| 3 | 10,440.0 | 3,654.0 | 6,786.0 | 931.3 | 7,499.0 | 4,995.0 | 525.0 | 0.0 | 19,686.3 | 0.0 |
| 4 | 10,413.9 | 3,471.3 | 6,942.6 | 881.7 | 8,738.8 | 4,995.0 | 525.0 | 0.0 | 21,033.0 | 0.0 |
| 5 | 10,104.0 | 3,789.0 | 6,315.0 | 881.7 | 9,749.2 | 4,995.0 | 525.0 | 0.0 | 21,415.8 | 0.0 |
| 6 | 9,918.5 | 4,176.2 | 5,742.3 | 933.9 | 10,662.7 | 4,995.0 | 525.0 | 0.0 | 21,808.9 | 0.0 |
| 7 | 9,803.7 | 4,357.2 | 5,446.5 | 1,015.6 | 11,479.7 | 4,995.0 | 525.0 | 0.0 | 22,411.7 | 0.0 |
| 8 | 9,907.0 | 4,812.0 | 5,095.0 | 1,128.8 | 12,187.3 | 4,995.0 | 525.0 | 0.0 | 22,881.1 | 0.0 |
| 9 | 9,957.9 | 5,271.8 | 4,686.1 | 1,275.2 | 12,773.1 | 4,995.0 | 525.0 | 0.0 | 23,204.4 | 0.0 |
| 10 | 10,256.7 | 5,731.7 | 4,525.0 | 1,426.1 | 13,376.4 | 4,995.0 | 525.0 | 0.0 | 23,797.5 | 0.0 |

**Value:** PV of periods 1–10 is $17,411.3 million. Period-11 NOPAT is $1,988.6 million; reinvestment is $639.4 million, or 32.15% of NOPAT; owner cash flow is $1,349.2 million; terminal value is $21,313.9 million and its PV is $8,735.1 million. Adding excess assets gives equity value of $30,342.0 million, or **$25.12 per share**.

## W5 — Financial Distress, probability 0.05

This is a recovery valuation rather than a going-concern DCF. Recovery percentages and the fraction of commitments that crystallize are judgments, not sourced facts.

| Recovery item | Book/reference amount | Recovery assumption | Recovery value |
|---|---:|---:|---:|
| Cash | 5,136.0 | 100% | 5,136.0 |
| Nanya investment | After-tax, lock-discounted value | 100% of modeled PV | 1,539.6 |
| Accounts receivable | 6,585.0 | 50% | 3,292.5 |
| Inventory | 3,016.0 | 25% | 754.0 |
| PP&E, Flash Ventures assets and selected other assets | 3,198.0 | 30% | 959.4 |
| **Realizable assets** |  |  | **11,681.5** |
| Filed liabilities | 7,659.0 | 100% | (7,659.0) |
| Incremental claims from $13,066.0 material cash requirements | 13,066.0 | 50% | (6,533.0) |
| Administration and wind-down | Realizable assets | 5% | (584.1) |
| **Unfloored common equity** |  |  | **(3,094.6)** |
| **Unfloored per share** |  |  | **$(2.56)** |
| **Floored per share** |  |  | **$0.00** |

The filed $13.066 billion of material requirements comprises $7.141 billion of Flash Ventures commitments, $5.628 billion of purchase and other commitments, and $297 million of operating leases. ([Sandisk, FY2027 Q1 Form 10-Q, liquidity table, p. 39](https://www.sec.gov/Archives/edgar/data/2023554/000162828026068601/sndk-20261002.htm)) Whether these would actually become allowed claims in a restructuring is legally and contractually uncertain. The 50% assumption is deliberately conservative and may double-count obligations that are avoidable or already reflected in operating assets.

## Material assumptions and evidence

| Assumption | Value and outcomes | Classification and evidence |
|---|---|---|
| Period-1 revenue | W1 $52.0bn; W2/W3 $50.0bn; W4 $40.0bn | **Judgment.** The latest sourced anchor is Q2 FY2027 revenue guidance of $12.2–$12.6bn, midpoint $12.4bn, or $49.6bn annualized. Q1 revenue was $11.031bn. ([Sandisk, Q1 FY2027 earnings release, pp. 2–3](https://www.sec.gov/Archives/edgar/data/2023554/000162828026068243/sndkq1-27ex991xpressrelease.htm)) W1 is 4.8% above the annualized guide; W2/W3 are 0.8% above; W4 is 19.4% below. |
| Period-1 segment mix | W1: DC/Edge/Consumer $27/$23/$2bn; W2/W3: $25/$23/$2bn; W4: $17/$21/$2bn | **Judgment anchored to sourced run rate.** Q1 segment revenue was Datacenter $4.802bn, Edge $5.832bn and Consumer $0.397bn. Datacenter’s W1/W2/W3 annual figures require continued growth; W4 assumes contract and customer losses. Same earnings release, “End Market Summary,” p. 2. |
| Revenue growth paths, P2–P10 | W1 DC `18,15,12,10,8,6,5,4,3.5%`; Edge `8,7,6,5,4.5,4,3.5,3.25,3%`; Consumer `3%` annually. W2 DC `10,5,0,5,6,5,4,3.5,3%`; Edge `-5,-10,-15,0,3,4,4,3.5,3%`; Consumer `0,-5,-10,0,2,3,3,3,3%`. W3 DC `8,18,25,22,15,10,7,5,4%`; Edge `-3,0,3,4,5,5,4,3.5,3%`; Consumer `0,0,2,2,2.5,3,3,3,3%`. W4 DC `-25,-20,-5,2,4,5,4,3.5,3%`; Edge `-20,-15,-5,2,3,4,4,3.5,3%`; Consumer `-10,-10,-5,0,2,3,3,3,3%` | **Judgments implementing, rather than changing, the weigh-stage operating paths.** Sandisk said AI demand was affecting pricing, mix and allocation and expected AI-driven demand through calendar 2027 and beyond, but did not quantify a ten-year segment forecast. ([Sandisk, FY2027 Q1 Form 10-Q, MD&A, “Operational Update”](https://www.sec.gov/Archives/edgar/data/2023554/000162828026068601/sndk-20261002.htm)) |
| Gross-margin paths P1–P10 | W1 `83,79,75,68,61,55,50,47,46,45%`; W2 `82.5,70,50,30,25,27,28,28,28,27%`; W3 `82.5,70,64,60,58,56,54,53,52,51%`; W4 `60,35,15,12,18,20,21,20,19.5,19%` | **Judgments.** Q1 GAAP gross margin was 85.0% and Q2 guidance was 84.4%–85.4%, but the research and weigh stages found the current level cycle- and contract-dependent. ([Sandisk, Q1 FY2027 earnings release, pp. 2–3](https://www.sec.gov/Archives/edgar/data/2023554/000162828026068243/sndkq1-27ex991xpressrelease.htm)) |
| Core OpEx ratios P1–P10 | W1 `4.5,5,5.5,6,6.5,7,7.5,8,8.5,9%`; W2 `4.5,5,6,7,8,7.5,7,6.5,6.2,6%`; W3 `5,6,7.5,8.5,9,9.5,10,10,10,10%`; W4 `7,10,13,12,10.5,10,10,10.5,10,10%` | **Judgments anchored to sourced expense.** Q1 GAAP operating expense was $598m, and Q2 guidance was $677–$745m. W3 retains higher R&D for HBF; W4 loses operating leverage. Same earnings release, pp. 2–3. |
| SBC ratios P1–P10 | W1/W2 approximately `1.2%` fading to `1.0%`; W3 `1.5%` fading to `1.0%`; W4 `1.4%,1.5%,1.5%,1.2%`, then about `1.0%` | **Judgment anchored to sourced expense.** Q1 segment reconciliation reported $91m SBC; Q2 guidance excluded $146–$197m of SBC from non-GAAP figures. SBC remains expensed. ([Sandisk, Form 10-Q, Note 9 segment reconciliation](https://www.sec.gov/Archives/edgar/data/2023554/000162828026068601/sndk-20261002.htm); earnings release, p. 3.) |
| Tax rate | All going concerns: `14.3,15,16.5,18,19,20,20,20,20,20%` | **Judgment anchored to sourced rates.** Q2 non-GAAP guidance uses 14.3%; FY2026’s reported effective rate was 12%; Q1 FY2027 expense was $1.218bn on $9.319bn pretax income, or 13.1%. The path fades toward 20%, below the 21% federal statutory rate because of the international footprint and credits. ([Sandisk, FY2026 Form 10-K, MD&A p. 48](https://www.sec.gov/Archives/edgar/data/2023554/000162828026057406/sndk-20260703.htm); FY2027 Q1 Form 10-Q, statement of operations p. 6.) |
| NOL treatment | Losses generate a carryforward; tax is zero while losses arise and future pretax income first consumes the NOL | **Model convention.** No immediate tax refund is assumed. Only W4 produces a forecast loss, and its subsequent income absorbs it. |
| D&A/revenue | W1 `0.8%→2.0%`; W2 `0.8%→2.0%`; W3 `0.8%→2.5%`; W4 `0.8%→2.0%` | **Judgment.** Historical consolidated D&A is understated relative to the economic asset base because Sandisk procures substantially all wafers through unconsolidated Flash Ventures and reimburses fixed costs and depreciation. ([Sandisk, Q1 Form 10-Q, Note 10, pp. 20–22](https://www.sec.gov/Archives/edgar/data/2023554/000162828026068601/sndk-20261002.htm)) |
| Capex/revenue | W1 `1.2%→2.5%`; W2 `1.2%→2.5%`, peaking at 3.0%; W3 `1.5%→3.0%`, peaking at 5.0%; W4 `1.0%→2.5%` | **Judgment.** Consolidated capex was only $177m in FY2026 and $54m in Q1 FY2027, but much of capacity funding appears as Flash Ventures loans, investments and commitments rather than consolidated PP&E. ([Sandisk, FY2026 Form 10-K, cash-flow discussion](https://www.sec.gov/Archives/edgar/data/2023554/000162828026057406/sndk-20260703.htm); Q1 Form 10-Q, cash-flow statement.) |
| NWC/revenue | W1 `10%→12%`; W2 `12%→14%→12%`; W3 `12%→13%→10%`; W4 `14%→28%→15%` | **Judgment anchored to the latest balance sheet.** Opening operating NWC is $3.513bn, derived from $10.216bn noncash operating current assets less $6.703bn current and noncurrent contract operating liabilities. Q1’s cash-conversion cycle was 149 days versus 113 days a year earlier. ([Sandisk, Q1 Form 10-Q, balance sheet p. 5 and MD&A cash conversion cycle](https://www.sec.gov/Archives/edgar/data/2023554/000162828026068601/sndk-20261002.htm)) |
| Other reinvestment/revenue | W1 `4.0%→2.0%`; W2 `4.0%→2.0%`; W3 `5.0%,6.0%,7.0%,7.0%→2.5%`; W4 `4.0%,6.0%,6.0%→2.0%` | **Judgment.** Captures Flash Ventures equipment loans, equity funding, building prepayments and other capacity investment. Q1 included $148m net Flash Ventures issuances. Kioxia and Sandisk announced more than $31bn of joint investment through 2032, contingent on government support; the model does not assume Sandisk funds half of that headline amount in addition to the ratios. ([Kioxia and Sandisk, “Kioxia and Sandisk to Invest Over $31 Billion in Japan,” 2026-08-27](https://apac.kioxia.com/en-apac/about/news/2026/20260827-3.html); Sandisk Q1 Form 10-Q, Note 10.) |
| Opening operating balance sheet | OCA $10,216m; operating current and contract liabilities $6,703m; net PP&E $705m; other operating assets $2,452m; goodwill $4,995m; noncurrent operating liabilities $525m; debt $0 | **Derived from sourced figures.** The latest filed balance sheet is October 2, 2026. ([Sandisk, Q1 Form 10-Q, balance sheet p. 5](https://www.sec.gov/Archives/edgar/data/2023554/000162828026068601/sndk-20261002.htm)) No later balance sheet was filed by the valuation date. The November split was noncash; therefore no unverified post-quarter cash movement is incorporated. |
| Excess cash | Cash $5,136m less $2,480m minimum operating balance = $2,656m | Cash is **sourced**; operating minimum is **judgment**, equal to 5% of the $12.4bn Q2 guidance midpoint annualized. Minimum cash is not added to equity because it is presumed necessary for operations and commitments. |
| Nanya excess asset | Cost $970m; fair value $2,289m; after-tax value `$970 + ($2,289−$970)×(1−21%) = $2,012.0m`; three-period PV at 9.33% = `$1,539.6m` | Cost, fair value and lock-up are **sourced**; tax and full-three-period discount are **judgments/derived**. Sandisk paid $970m on April 8, 2026; the shares have a statutory three-year lock. ([Sandisk, FY2026 Form 10-K, Note 11 p. 91](https://www.sec.gov/Archives/edgar/data/2023554/000162828026057406/sndk-20260703.htm); Q1 Form 10-Q, Note 6 p. 17.) The discount is conservative because the remaining lock period from valuation is under three full years. |
| Debt share `L` | `0 / invested capital = 0%`; all outcomes | **Derived.** No funded debt and no revolver balance were outstanding. Thus base and “without new borrowing” values are identical. The model does not treat Flash Ventures equipment funding or contract liabilities as debt because they arise with operating assets or supply. |
| Share count | 151m guided diluted shares × 8 split = 1,208m; held constant | **Derived from sourced guidance and split.** ([Sandisk, Q1 FY2027 earnings release, pp. 1 and 3](https://www.sec.gov/Archives/edgar/data/2023554/000162828026068243/sndkq1-27ex991xpressrelease.htm)) The model follows the required constant-share convention and therefore ignores future repurchases and issuance. |
| Terminal growth `g` | 3.00%; all going concerns | **Judgment.** The Federal Reserve’s longer-run PCE inflation objective is 2%, while CBO projects real GDP growth averaging 1.8% from 2027–2036. A 3% nominal company growth rate is below their simple sum and within CBO’s 2036 nominal-growth uncertainty range. ([Federal Reserve, July 2026 Monetary Policy Report, longer-run goals statement](https://www.federalreserve.gov/monetarypolicy/2026-07-mpr-statement.htm); [CBO, The Budget and Economic Outlook: 2026 to 2036, Figure 2-1](https://www.cbo.gov/publication/62105)) |
| Historical ROIC | TTM NOPAT `$20,993×(1−13%) = $18,263.9m`; latest invested capital `$18,134−$5,136−$2,289 = $10,709m`; FY2025 invested capital `$9,216+$1,849−$1,481 = $9,584m`; average `$10,146.5m`; ROIC `180.0%` | **Derived from filings.** This is not used as a sustainable benchmark: it reflects exceptional current pricing, customer funding and an off-balance-sheet manufacturing structure. |
| Terminal return on new capital `R` | W1/W3 15.00%; W2/W4 9.33% | W1/W3 are **judgment backed by a peer**. Micron FY2025 generated $9.770bn operating income on $37.378bn revenue and an approximately 15.2% after-tax return on year-end financing-based invested capital; 15% is used for outcomes with a surviving moat. ([Micron, FY2026 Form 10-K, financial statements pp. 67–68](https://www.sec.gov/Archives/edgar/data/723125/000072312526000023/mu-20260903.htm)) W2/W4 have no terminal moat, so `R=r` as required. |
| Terminal reinvestment | W1/W3 `g/R = 3%/15% = 20.00%` of period-11 NOPAT; W2/W4 `3%/9.33% = 32.1543%` | **Derived.** No terminal borrowing is added because `L=0`. |
| Pre-fade sensitivity | Period-3 operating margin, capex/revenue, D&A/revenue and NWC/revenue are held through period 10 and the terminal calculation | **Model convention.** Period 3 is the last explicit contract/cycle-development year; fading begins in period 4. Other reinvestment remains on its base path because the requested sensitivity names only margin, capex, D&A and working capital. |
| Distress recovery | AR 50%; inventory 25%; selected other operating assets 30%; 50% of $13.066bn requirements becomes incremental claims; administration 5% of realizable assets | **Judgments.** Filed asset, liability and commitment amounts come from the October 2, 2026 10-Q. There is no restructuring plan or recovery analysis from the company, so the outcome is necessarily approximate. |

## Limitations and evidence disagreements

- The weigh-stage outcomes and probabilities are unchanged. No stock price, analyst target, analyst consensus, or reverse DCF was used.
- Segment revenue is disclosed, but segment margins and segment reinvestment are not. The model therefore forecasts segment revenue separately and applies consolidated margins and reinvestment ratios.
- The current 85% gross margin and 79.6% operating margin are observable but not demonstrated as sustainable. The fade is the central modeling judgment.
- The model treats customer and contract liabilities as operating financing. If contracts instead unwind without corresponding sales, W4’s working-capital requirement could be worse than modeled.
- Flash Ventures makes conventional capex ratios misleading. The separate “other reinvestment” line is meant to prevent the low reported consolidated capex from overstating owner cash flow, but the exact allocation of the announced $31 billion investment is unknown.
- Period-10 margin benchmarks are imperfect. TSMC is a foundry with a broader process moat; Micron mixes DRAM and NAND. They establish that the selected margins have existed at scaled semiconductor manufacturers, not that Sandisk will achieve them.
- Terminal value contributes 44% of pre-excess value in W1, 35% in W2, 54% in W3 and 33% in W4, so terminal margin and `R` remain material.
- The Nanya fair value can change before the lock expires. The model freezes the October 2 fair value, taxes the unrealized gain and discounts it, rather than forecasting Nanya’s price.
- The minimum operating cash balance and all distress haircuts are judgments. There is no disclosed minimum liquidity policy or liquidation estimate.
- The 180% trailing ROIC is a cycle-distorted observation and is not evidence for a perpetual return.
- Owner capital is the balancing financing account, not a prediction of GAAP equity. Goodwill is held constant; no further impairment is modeled in going concerns.
- Negative working-capital investment in later periods represents release of working capital as ratios fade; it is not a separate source of recurring terminal value.

## Required tables

### Persistence

| ID | Period-10 operating margin | Benchmark or peer for the margin | Moat beyond period 10 (or none) | Return on new capital R | Benchmark or peer for R |
|---|---:|---|---|---:|---|
| W1 | 35.0% | Judgment below TSMC’s 45.7% 2024 and 50.8% 2025 operating margins ([TSMC, 2025 Annual Report, Financial Performance](https://investor.tsmc.com/static/annualReports/2025/english/index.html)) | Contract allocation/customer captivity plus Flash Ventures scale and know-how remain effective | 15.00% | Micron FY2025 financing-based after-tax operating return approximately 15.2% |
| W2 | 20.0% | Below Micron FY2025 operating margin of 26.1%; allows for pure-NAND cyclicality | None | 9.33% | None; `R=r` |
| W3 | 40.0% | Below TSMC’s 45.7%–50.8% 2024–2025 range | HBF know-how, qualification and strategic position survive | 15.00% | Micron FY2025 financing-based after-tax operating return approximately 15.2% |
| W4 | 8.0% | Judgment near Sandisk FY2025’s normalized mid-single-digit result after reversing the $1.8bn goodwill impairment ([Sandisk, FY2026 Form 10-K, MD&A and Note 5](https://www.sec.gov/Archives/edgar/data/2023554/000162828026057406/sndk-20260703.htm)) | None | 9.33% | None; `R=r` |

### Sensitivities

| ID | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at the pre-fade year |
|---|---:|---:|---:|---:|
| W1 | $316.02 | $242.41 | $273.63 | $436.93 |
| W2 | $115.91 | $97.61 | $105.77 | $177.02 |
| W3 | $325.00 | $238.61 | $275.00 | $352.63 |
| W4 | $27.09 | $23.54 | $25.12 | $12.70 |
| W5 | $0.00 | $0.00 | $0.00 | $0.00 |

### Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| W1 | Contracted Platform | 0.25 | $273.63 |
| W2 | Cycle Normalizes | 0.45 | $105.77 |
| W3 | HBF Platform | 0.10 | $275.00 |
| W4 | Moat Erosion | 0.15 | $25.12 |
| W5 | Financial Distress | 0.05 | $0.00 |
| **Probability-weighted** |  | **1.00** | **$147.27** |