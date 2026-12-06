Constants — `r = 9.29% = 4.88%` nominal 10-year Treasury, November 9, 2026 ([U.S. Treasury, Daily Treasury Par Yield Curve Rates, 11/09/2026 row](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value=2026&type=daily_treasury_yield_curve)) `+ 4.41%` implied U.S. ERP, trailing 12-month adjusted payout, November 1, 2026 ([Damodaran, Equity Risk Premiums](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm?lfrom=202213444)); valuation date November 9, 2026 CST; security Intuit Inc. Nasdaq common stock, ticker INTU; diluted shares `268.236 million`; excess assets `$3,698 million`; `L = $6,699 corporate debt / $21,243 operating invested capital = 31.5350939%`; schedules are USD millions except percentages and per-share values.

Evidence labels are [S] sourced fact, [D] reproduced calculation, and [J] judgment. Sources were retrieved November 9, 2026 through 16:21 CST. All calculations, decimal discount factors, assertions, and schedules reproduce in [03-model-dcf.ps1](C:/Users/Dylan/projects/company-reports/INTU/INTU-20261109T213926Z-8671/workings/03-model-dcf.ps1).

The probability-weighted scenario value is **$415.04 per share**. This is a weighted set of representative paths, not a statistical expectation or market-price comparison.

## A — Agentic expansion

Value: **$664.50 per share**; with net borrowing set to zero: **$628.93**. Explicit-period owner cash has present value `$58,673.48`; terminal value contributes `$115,872.35` present value; excess assets add `$3,698`. [D]

The path assumes third-party AI distribution and accountant/Enterprise Suite channels become material, supporting business-platform customer growth and stronger cross-sell. Revenue reaches `$65.0 billion` in P10, while owner-cash margin remains 22.1% after elevated loan-book and strategic reinvestment. [J]

### Income statement

|P|End|Business|Consumer|Mailchimp|Revenue|Growth|Op. margin|Op. income|Interest|Tax|Net income|
|---:|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
|1|2027-11-08|13,565.09|9,195.31|1,273.79|24,034.19|12.1%|32.4%|7,787.08|277.22|1,802.36|5,707.49|
|2|2028-11-08|15,871.15|10,068.86|1,337.48|27,277.49|13.5%|33.5%|9,137.96|289.19|2,123.70|6,725.07|
|3|2029-11-08|18,569.25|11,025.41|1,431.10|31,025.76|13.7%|34.5%|10,703.89|303.22|2,496.16|7,904.50|
|4|2030-11-08|21,540.33|12,017.69|1,545.59|35,103.61|13.1%|35.0%|12,286.26|323.11|2,871.16|9,092.00|
|5|2031-11-08|24,879.08|13,039.20|1,669.23|39,587.51|12.8%|35.5%|14,053.57|350.46|3,288.75|10,414.36|
|6|2032-11-08|29,108.52|14,343.12|1,802.77|45,254.41|14.3%|36.0%|16,291.59|386.54|3,817.21|12,087.83|
|7|2033-11-08|33,474.80|15,634.00|1,928.97|51,037.77|12.8%|36.0%|18,373.60|423.65|4,307.99|13,641.96|
|8|2034-11-08|37,826.53|16,884.72|2,044.71|56,755.95|11.2%|35.5%|20,148.36|467.17|4,723.49|14,957.71|
|9|2035-11-08|41,609.18|17,897.80|2,146.94|61,653.92|8.6%|35.0%|21,578.87|515.57|5,055.19|16,008.11|
|10|2036-11-08|44,105.73|18,703.20|2,232.82|65,041.75|5.5%|34.5%|22,439.40|567.13|5,249.35|16,622.93|

Interest and other income is zero: income attributable to the separately valued excess assets has been removed. Loan revenue and SPV funding costs remain within operating margin.

### Owner cash flow

|P|D&A|Capex|WC inv.|Other reinv.|Net inv.|Net borrow|Owner cash|OCF margin|PV owner cash|
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
|1|865.23|264.38|120.17|721.03|240.34|75.79|5,542.94|23.1%|5,071.77|
|2|927.43|327.33|163.66|954.71|518.27|163.44|6,370.23|23.4%|5,333.28|
|3|992.82|403.33|217.18|1,241.03|868.72|273.95|7,309.73|23.6%|5,599.64|
|4|1,053.11|491.45|280.83|1,579.66|1,298.83|409.59|8,202.75|23.4%|5,749.60|
|5|1,108.45|593.81|316.70|1,979.38|1,781.44|561.78|9,194.70|23.2%|5,897.06|
|6|1,221.87|678.82|316.78|2,488.99|2,262.72|713.55|10,538.66|23.3%|6,184.48|
|7|1,326.98|765.57|306.23|2,909.15|2,653.96|836.93|11,824.93|23.2%|6,349.44|
|8|1,418.90|794.58|283.78|3,291.85|2,951.31|930.70|12,937.10|22.8%|6,356.14|
|9|1,541.35|801.50|308.27|3,575.93|3,144.35|991.57|13,855.34|22.5%|6,228.64|
|10|1,626.04|845.54|325.21|3,772.42|3,317.13|1,046.06|14,351.86|22.1%|5,903.42|

P10 bridge: `16,622.93 + 1,626.04 − 845.54 − 325.21 − 3,772.42 + 1,046.06 = 14,351.86`. SBC remains expensed inside net income.

### Operating balance sheet

|P|Operating cash|Gross loan book|SPV funding|Net loan book|Other net operating assets|Invested capital|Corporate debt|Operating equity|
|---:|---:|---:|---:|---:|---:|---:|---:|---:|
|1|3,000.00|1,894.05|1,115.50|778.55|17,704.79|21,483.34|6,024.79|15,458.55|
|2|3,000.00|2,272.86|1,338.60|934.26|18,067.35|22,001.61|6,188.23|15,813.38|
|3|3,000.00|2,727.43|1,606.32|1,121.11|18,749.22|22,870.34|6,462.18|16,408.15|
|4|3,000.00|3,218.37|1,895.46|1,322.91|19,846.26|24,169.17|6,871.77|17,297.40|
|5|3,000.00|3,701.13|2,179.78|1,521.35|21,429.26|25,950.61|7,433.55|18,517.06|
|6|3,000.00|4,145.26|2,441.35|1,703.91|23,509.42|28,213.33|8,147.10|20,066.23|
|7|3,000.00|4,559.79|2,685.48|1,874.30|25,992.99|30,867.29|8,984.03|21,883.26|
|8|3,000.00|4,924.57|2,900.32|2,024.25|28,794.35|33,818.60|9,914.73|23,903.87|
|9|3,000.00|5,220.04|3,074.34|2,145.70|31,817.25|36,962.95|10,906.30|26,056.65|
|10|3,000.00|5,481.05|3,228.06|2,252.99|35,027.09|40,280.08|11,952.36|28,327.72|

`Ending invested capital = opening invested capital + net investment`; `ending debt = opening debt + L × net investment`.

### Partition tests

Thresholds relevant to A are business three-year CAGR above 15%, Consumer above 8% by P5, online customer growth of at least 8% twice, a material new-channel cause, and P6–P10 average growth/OCF margins of at least 10%/21%.

|P|End|Business 3y|Consumer 3y|Online growth|Channel cause|3y revenue|OCF margin|P6–10 growth|P6–10 OCF|E pass|A pass|
|---:|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
|1|2027-11-08|—|—|5.0%|0|—|23.1%|—|—|0|0|
|2|2028-11-08|—|—|8.0%|0|—|23.4%|—|—|0|0|
|3|2029-11-08|17.0%|8.7%|9.0%|1|13.1%|23.6%|—|—|0|0|
|4|2030-11-08|16.7%|9.3%|10.0%|1|13.5%|23.4%|—|—|0|0|
|5|2031-11-08|16.2%|9.0%|10.0%|1|13.2%|23.2%|—|—|0|0|
|6|2032-11-08|16.2%|9.2%|9.0%|1|13.4%|23.3%|—|—|0|0|
|7|2033-11-08|15.8%|9.2%|8.0%|1|13.3%|23.2%|—|—|0|0|
|8|2034-11-08|15.0%|9.0%|7.0%|1|12.8%|22.8%|—|—|0|0|
|9|2035-11-08|12.6%|7.7%|6.0%|1|10.9%|22.5%|—|—|0|0|
|10|2036-11-08|9.6%|6.2%|5.0%|1|8.4%|22.1%|10.5%|22.8%|0|1|

Prominent overlap finding: A also satisfies C’s numerical customer, share, P3–P5 growth and P8–P10 persistence tests. It remains A because the partition tests A before C and the material new-channel condition is satisfied.

## C — Platform compounding

Value: **$446.23 per share**; with net borrowing set to zero: **$425.58**. Explicit owner cash contributes `$46,743.05` present value and terminal value `$69,254.85`, before excess assets. [D]

QuickBooks/accountant switching costs hold, online customer growth recovers to 4%–5%, and price, mix, money, payroll, assisted tax and mid-market attachment compound the installed base. Mailchimp stabilizes. P10 owner-cash margin is 20.8%. [J]

### Income statement

|P|End|Business|Consumer|Mailchimp|Revenue|Growth|Op. margin|Op. income|Interest|Tax|Net income|
|---:|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
|1|2027-11-08|13,432.12|9,131.27|1,263.56|23,826.95|11.1%|31.8%|7,576.97|277.22|1,751.94|5,547.81|
|2|2028-11-08|15,043.98|9,679.15|1,276.19|25,999.32|9.1%|32.5%|8,449.78|285.91|1,959.33|6,204.54|
|3|2029-11-08|16,774.03|10,259.90|1,301.72|28,335.65|9.0%|33.0%|9,350.76|293.88|2,173.65|6,883.23|
|4|2030-11-08|18,619.18|10,824.19|1,340.77|30,784.14|8.6%|33.3%|10,251.12|305.68|2,386.90|7,558.53|
|5|2031-11-08|20,481.09|11,365.40|1,380.99|33,227.49|7.9%|33.5%|11,131.21|321.20|2,594.40|8,215.60|
|6|2032-11-08|22,324.39|11,876.85|1,422.42|35,623.66|7.2%|33.5%|11,933.93|341.12|2,782.27|8,810.53|
|7|2033-11-08|24,110.34|12,351.92|1,465.09|37,927.36|6.5%|33.3%|12,629.81|359.23|2,944.94|9,325.64|
|8|2034-11-08|26,159.72|13,093.04|1,509.05|40,761.81|7.5%|33.0%|13,451.40|381.62|3,136.75|9,933.03|
|9|2035-11-08|28,121.70|13,813.15|1,554.32|43,489.17|6.7%|32.7%|14,220.96|409.03|3,314.86|10,497.07|
|10|2036-11-08|29,527.79|14,296.61|1,600.95|45,425.35|4.5%|32.5%|14,763.24|440.41|3,437.48|10,885.35|

### Owner cash flow

|P|D&A|Capex|WC inv.|Other reinv.|Net inv.|Net borrow|Owner cash|OCF margin|PV owner cash|
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
|1|857.77|262.10|95.31|524.19|23.83|7.51|5,531.50|23.2%|5,061.30|
|2|909.98|285.99|104.00|649.98|130.00|40.99|6,115.54|23.5%|5,120.04|
|3|963.41|340.03|141.68|850.07|368.36|116.16|6,631.03|23.4%|5,079.72|
|4|1,015.88|369.41|153.92|1,077.44|584.90|184.45|7,158.08|23.3%|5,017.36|
|5|1,063.28|398.73|166.14|1,329.10|830.69|261.96|7,646.87|23.0%|4,904.35|
|6|1,104.33|427.48|178.12|1,603.06|1,104.33|348.25|8,054.45|22.6%|4,726.65|
|7|1,137.82|455.13|151.71|1,896.37|1,365.38|430.58|8,390.83|22.1%|4,505.49|
|8|1,182.09|489.14|163.05|2,201.14|1,671.23|527.03|8,788.82|21.6%|4,318.04|
|9|1,217.70|521.87|173.96|2,435.39|1,913.52|603.43|9,186.98|21.1%|4,129.99|
|10|1,226.48|545.10|181.70|2,621.04|2,121.36|668.97|9,432.96|20.8%|3,880.11|

P10 bridge: `10,885.35 + 1,226.48 − 545.10 − 181.70 − 2,621.04 + 668.97 = 9,432.96`.

### Operating balance sheet

|P|Operating cash|Gross loan book|SPV funding|Net loan book|Other net operating assets|Invested capital|Corporate debt|Operating equity|
|---:|---:|---:|---:|---:|---:|---:|---:|---:|
|1|3,000.00|1,811.70|1,067.00|744.70|17,522.13|21,266.83|5,956.51|15,310.31|
|2|3,000.00|2,029.10|1,195.04|834.06|17,562.76|21,396.82|5,997.51|15,399.32|
|3|3,000.00|2,272.60|1,338.44|934.15|17,831.04|21,765.19|6,113.67|15,651.51|
|4|3,000.00|2,499.86|1,472.29|1,027.57|18,322.52|22,350.09|6,298.12|16,051.97|
|5|3,000.00|2,699.84|1,590.07|1,109.77|19,071.00|23,180.77|6,560.08|16,620.69|
|6|3,000.00|2,861.84|1,685.48|1,176.36|20,108.75|24,285.11|6,908.33|17,376.78|
|7|3,000.00|3,004.93|1,769.75|1,235.18|21,415.31|25,650.49|7,338.91|18,311.58|
|8|3,000.00|3,125.12|1,840.54|1,284.58|23,037.14|27,321.73|7,865.93|19,455.79|
|9|3,000.00|3,234.50|1,904.96|1,329.54|24,905.71|29,235.25|8,469.36|20,765.89|
|10|3,000.00|3,347.71|1,971.63|1,376.08|26,980.54|31,356.61|9,138.34|22,218.28|

### Partition tests

C requires two periods of at least 4% online customer growth by P5, TurboTax share no worse than two points below FY2026, P3–P5 CAGR of at least 7%, and P8–P10 average growth/OCF margins of at least 6%/18%.

|P|End|Online growth|TT share Δ pp|3y revenue|OCF margin|P3–5 CAGR|P8–10 growth|P8–10 OCF|E pass|A pass|C pass|
|---:|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
|1|2027-11-08|4.0%|-0.5|—|23.2%|—|—|—|0|0|0|
|2|2028-11-08|4.0%|-1.0|—|23.5%|—|—|—|0|0|0|
|3|2029-11-08|5.0%|-1.0|9.7%|23.4%|—|—|—|0|0|0|
|4|2030-11-08|5.0%|-1.5|8.9%|23.3%|—|—|—|0|0|0|
|5|2031-11-08|5.0%|-1.5|8.5%|23.0%|8.5%|—|—|0|0|0|
|6|2032-11-08|4.5%|-1.5|7.9%|22.6%|8.5%|—|—|0|0|0|
|7|2033-11-08|4.0%|-1.5|7.2%|22.1%|8.5%|—|—|0|0|0|
|8|2034-11-08|4.0%|-1.5|7.0%|21.6%|8.5%|—|—|0|0|0|
|9|2035-11-08|3.5%|-1.5|6.9%|21.1%|8.5%|—|—|0|0|0|
|10|2036-11-08|3.0%|-1.5|6.2%|20.8%|8.5%|6.2%|21.2%|0|0|1|

C fails A because its business/Consumer three-year growth and online growth do not reach A’s thresholds and no external channel becomes a material cause.

## M — Franchise maturity

Value: **$294.87 per share**; with net borrowing set to zero: **$286.40**. Explicit owner cash contributes `$37,490.21` present value, terminal value `$37,905.85`, and excess assets `$3,698`. [D]

Online customer acquisition slows, price and mix carry more of revenue, and consolidated growth declines toward 2.6%. Margin contracts as weaker scale leverage and continuing replacement investment offset lower customer-acquisition spending. [J]

### Income statement

|P|End|Business|Consumer|Mailchimp|Revenue|Growth|Op. margin|Op. income|Interest|Tax|Net income|
|---:|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
|1|2027-11-08|13,325.75|9,076.39|1,255.89|23,658.02|10.3%|31.5%|7,452.28|277.22|1,722.01|5,453.04|
|2|2028-11-08|14,391.81|9,348.68|1,230.77|24,971.25|5.6%|31.0%|7,741.09|280.90|1,790.45|5,669.75|
|3|2029-11-08|15,255.32|9,582.40|1,218.46|26,056.17|4.3%|30.5%|7,947.13|281.35|1,839.79|5,826.00|
|4|2030-11-08|16,018.08|9,774.04|1,218.46|27,010.59|3.7%|30.0%|8,103.18|282.16|1,877.04|5,943.97|
|5|2031-11-08|16,738.90|9,969.52|1,230.64|27,939.06|3.4%|29.5%|8,242.02|284.33|1,909.85|6,047.85|
|6|2032-11-08|17,408.45|10,168.92|1,242.95|28,820.32|3.2%|29.0%|8,357.89|288.53|1,936.65|6,132.72|
|7|2033-11-08|18,069.97|10,372.29|1,255.38|29,697.65|3.0%|28.5%|8,463.83|289.94|1,961.73|6,212.15|
|8|2034-11-08|18,702.42|10,579.74|1,267.93|30,550.10|2.9%|28.0%|8,554.03|295.30|1,982.09|6,276.63|
|9|2035-11-08|19,300.90|10,791.33|1,280.61|31,372.85|2.7%|27.5%|8,627.53|305.32|1,997.33|6,324.88|
|10|2036-11-08|19,879.93|11,007.16|1,293.42|32,180.51|2.6%|27.0%|8,688.74|319.73|2,008.56|6,360.45|

### Owner cash flow

|P|D&A|Capex|WC inv.|Other reinv.|Net inv.|Net borrow|Owner cash|OCF margin|PV owner cash|
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
|1|851.69|260.24|47.32|236.58|-307.55|-96.99|5,663.61|23.9%|5,182.18|
|2|898.97|249.71|49.94|249.71|-349.60|-110.25|5,909.10|23.7%|4,947.21|
|3|938.02|260.56|52.11|312.67|-312.67|-98.60|6,040.07|23.2%|4,627.01|
|4|945.37|270.11|54.02|405.16|-216.08|-68.14|6,091.92|22.6%|4,270.04|
|5|977.87|279.39|55.88|558.78|-83.82|-26.43|6,105.24|21.9%|3,915.62|
|6|979.89|288.20|57.64|720.51|86.46|27.27|6,073.52|21.1%|3,564.17|
|7|980.02|296.98|59.40|950.32|326.67|103.02|5,988.50|20.2%|3,215.55|
|8|977.60|305.50|61.10|1,222.00|611.00|192.68|5,858.31|19.2%|2,878.25|
|9|972.56|313.73|62.75|1,474.52|878.44|277.02|5,723.46|18.2%|2,572.97|
|10|965.42|321.81|64.36|1,641.21|1,061.96|334.89|5,633.38|17.5%|2,317.21|

P10 bridge: `6,360.45 + 965.42 − 321.81 − 64.36 − 1,641.21 + 334.89 = 5,633.38`.

### Operating balance sheet

|P|Operating cash|Gross loan book|SPV funding|Net loan book|Other net operating assets|Invested capital|Corporate debt|Operating equity|
|---:|---:|---:|---:|---:|---:|---:|---:|---:|
|1|3,000.00|1,729.35|1,018.50|710.85|17,224.60|20,935.45|5,852.01|15,083.43|
|2|3,000.00|1,729.35|1,018.50|710.85|16,875.00|20,585.85|5,741.77|14,844.08|
|3|3,000.00|1,694.76|998.13|696.63|16,576.54|20,273.17|5,643.16|14,630.01|
|4|3,000.00|1,643.92|968.19|675.73|16,381.36|20,057.09|5,575.02|14,482.07|
|5|3,000.00|1,594.60|939.14|655.46|16,317.81|19,973.27|5,548.59|14,424.68|
|6|3,000.00|1,562.71|920.36|642.35|16,417.38|20,059.73|5,575.86|14,483.88|
|7|3,000.00|1,562.71|920.36|642.35|16,744.05|20,386.41|5,678.87|14,707.53|
|8|3,000.00|1,578.34|929.56|648.78|17,348.63|20,997.41|5,871.55|15,125.86|
|9|3,000.00|1,609.90|948.15|661.75|18,214.10|21,875.85|6,148.57|15,727.28|
|10|3,000.00|1,642.10|967.12|674.99|19,262.82|22,937.81|6,483.46|16,454.35|

### Partition tests

|P|End|Online growth|TT share Δ pp|3y revenue|OCF margin|E quantitative|E cause|E pass|A pass|C pass|M pass|
|---:|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
|1|2027-11-08|3.0%|-1.0|—|23.9%|0|0|0|0|0|0|
|2|2028-11-08|2.0%|-2.0|—|23.7%|0|0|0|0|0|0|
|3|2029-11-08|2.0%|-2.5|6.7%|23.2%|0|0|0|0|0|0|
|4|2030-11-08|1.0%|-3.0|4.5%|22.6%|0|0|0|0|0|0|
|5|2031-11-08|0.0%|-3.5|3.8%|21.9%|0|0|0|0|0|0|
|6|2032-11-08|0.0%|-4.0|3.4%|21.1%|0|0|0|0|0|0|
|7|2033-11-08|-1.0%|-4.0|3.2%|20.2%|0|0|0|0|0|0|
|8|2034-11-08|0.0%|-4.0|3.0%|19.2%|0|0|0|0|0|0|
|9|2035-11-08|1.0%|-4.0|2.9%|18.2%|1|0|0|0|0|0|
|10|2036-11-08|1.0%|-4.0|2.7%|17.5%|1|0|0|0|0|1|

The path crosses E’s quantitative three-year-growth test in P9–P10, but there is no primary-evidence causal attribution to structural AI, migration, pricing, regulatory or partner displacement. It therefore does not pass E. C fails because P3–P5 CAGR is 3.8% versus 7%, customer growth never returns to 4%, and TurboTax share is down 3.5 points at P5. M is the ordered residual.

## E — Open-stack erosion

Value: **$110.28 per share**; with net borrowing set to zero: **$108.11**. Explicit owner cash contributes `$17,558.40` present value and terminal value `$8,323.87`, before excess assets. [D]

AI interfaces, migration tools and lower-price tax/accounting products produce persistent customer and price loss. The model assumes the loan book runs down, restructuring offsets working-capital release, and the P5 E test triggers. [J]

### Income statement

|P|End|Business|Consumer|Mailchimp|Revenue|Growth|Op. margin|Op. income|Interest|Tax|Net income|
|---:|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
|1|2027-11-08|13,166.19|9,039.80|1,248.21|23,454.20|9.4%|29.5%|6,918.99|277.22|1,594.02|5,047.74|
|2|2028-11-08|13,429.51|9,130.19|1,185.80|23,745.51|1.2%|25.0%|5,936.38|283.78|1,356.62|4,295.98|
|3|2029-11-08|13,429.51|8,947.59|1,090.94|23,468.04|-1.2%|20.0%|4,693.61|286.75|1,057.65|3,349.21|
|4|2030-11-08|13,160.92|8,679.16|1,003.66|22,843.75|-2.7%|15.0%|3,426.56|290.39|752.68|2,383.49|
|5|2031-11-08|13,029.31|8,505.58|953.48|22,488.37|-1.6%|12.0%|2,698.60|294.72|576.93|1,826.95|
|6|2032-11-08|13,029.31|8,420.52|924.88|22,374.71|-0.5%|10.0%|2,237.47|300.50|464.87|1,472.10|
|7|2033-11-08|13,094.46|8,420.52|915.63|22,430.61|0.2%|10.0%|2,243.06|300.87|466.13|1,476.07|
|8|2034-11-08|13,225.40|8,462.63|915.63|22,603.66|0.8%|10.5%|2,373.38|302.71|496.96|1,573.71|
|9|2035-11-08|13,384.11|8,547.25|924.78|22,856.14|1.1%|11.0%|2,514.18|305.67|530.04|1,678.46|
|10|2036-11-08|13,584.87|8,675.46|938.66|23,198.98|1.5%|11.5%|2,667.88|309.80|565.94|1,792.15|

### Owner cash flow

|P|D&A|Capex|WC inv.|Other reinv.|Net inv.|Net borrow|Owner cash|OCF margin|PV owner cash|
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
|1|844.35|258.00|0.00|469.08|-117.27|-36.98|5,128.03|21.9%|4,692.13|
|2|902.33|237.46|-118.73|593.64|-189.96|-59.91|4,426.03|18.6%|3,705.56|
|3|938.72|211.21|-117.34|704.04|-140.81|-44.40|3,445.61|14.7%|2,639.52|
|4|959.44|182.75|-114.22|799.53|-91.37|-28.82|2,446.05|10.7%|1,714.53|
|5|1,011.98|179.91|-67.47|899.53|0.00|0.00|1,826.95|8.1%|1,171.72|
|6|1,006.86|179.00|-44.75|894.99|22.37|7.06|1,456.78|6.5%|854.89|
|7|964.52|179.44|0.00|897.22|112.15|35.37|1,399.28|6.2%|751.35|
|8|904.15|180.83|0.00|904.15|180.83|57.02|1,449.91|6.4%|712.36|
|9|868.53|182.85|0.00|937.10|251.42|79.28|1,506.33|6.6%|677.17|
|10|811.96|185.59|0.00|974.36|347.98|109.74|1,553.90|6.7%|639.17|

P10 bridge: `1,792.15 + 811.96 − 185.59 − 0 − 974.36 + 109.74 = 1,553.90`.

### Operating balance sheet

|P|Operating cash|Gross loan book|SPV funding|Net loan book|Other net operating assets|Invested capital|Corporate debt|Operating equity|
|---:|---:|---:|---:|---:|---:|---:|---:|---:|
|1|3,000.00|1,647.00|970.00|677.00|17,448.73|21,125.73|5,912.02|15,213.71|
|2|3,000.00|1,317.60|776.00|541.60|17,394.16|20,935.76|5,852.11|15,083.65|
|3|3,000.00|1,054.08|620.80|433.28|17,361.68|20,794.96|5,807.71|14,987.25|
|4|3,000.00|895.97|527.68|368.29|17,335.29|20,703.58|5,778.89|14,924.69|
|5|3,000.00|806.37|474.91|331.46|17,372.12|20,703.58|5,778.89|14,924.69|
|6|3,000.00|766.05|451.17|314.89|17,411.07|20,725.96|5,785.95|14,940.01|
|7|3,000.00|766.05|451.17|314.89|17,523.22|20,838.11|5,821.32|15,016.79|
|8|3,000.00|766.05|451.17|314.89|17,704.05|21,018.94|5,878.34|15,140.60|
|9|3,000.00|766.05|451.17|314.89|17,955.47|21,270.36|5,957.63|15,312.73|
|10|3,000.00|766.05|451.17|314.89|18,303.45|21,618.34|6,067.36|15,550.98|

### Partition tests

|P|End|Erosion cause|Online growth|TT share Δ pp|3y revenue|OCF margin|E quantitative|E pass|
|---:|---|---:|---:|---:|---:|---:|---:|---:|
|1|2027-11-08|0|2.0%|-1.0|—|21.9%|0|0|
|2|2028-11-08|1|-2.0%|-3.0|—|18.6%|0|0|
|3|2029-11-08|1|-4.0%|-5.0|3.0%|14.7%|1|0|
|4|2030-11-08|1|-5.0%|-6.0|-0.9%|10.7%|1|0|
|5|2031-11-08|1|-5.0%|-7.0|-1.8%|8.1%|1|1|
|6|2032-11-08|1|-4.0%|-8.0|-1.6%|6.5%|1|0|
|7|2033-11-08|1|-3.0%|-8.0|-0.6%|6.2%|1|0|
|8|2034-11-08|1|-2.0%|-8.0|0.2%|6.4%|1|0|
|9|2035-11-08|1|-1.0%|-8.0|0.7%|6.6%|1|0|
|10|2036-11-08|1|0.0%|-8.0|1.1%|6.7%|1|1|

The ordered E test is only formally evaluated at P5 and P10. It passes at both.

## D — Funding failure

The unfloored value is **negative $3.03 per share**; the common-equity floor produces **$0**. Net borrowing is already unavailable, so the zero-borrowing value is also $0. The path has no terminal value and assumes zero common recovery after the P3 restructuring. [J]

|P|End|Revenue|Op. margin|Op. income|Interest|Tax|Net income|D&A|Capex|WC inv.|Other/restructuring|Net borrowing|Owner cash|Distress pass|
|---:|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
|1|2027-11-08|22,921.03|27.0%|6,188.68|277.22|1,418.75|4,492.71|825.16|229.21|458.42|687.63|0.00|3,942.60|0|
|2|2028-11-08|16,044.72|-15.0%|-2,406.71|416.43|0.00|-2,823.14|802.24|80.22|-802.24|2,406.71|-500.00|-4,205.60|0|
|3|2029-11-08|0.00|0.0%|0.00|0.00|0.00|0.00|0.00|0.00|0.00|6,000.00|0.00|-6,000.00|1|

P2 bridge: `−2,823.14 + 802.24 − 80.22 − (−802.24) − 2,406.71 − 500 = −4,205.60`.

Discounted P1–P3 receipts total negative `$4,509.86`; adding `$3,698` excess assets leaves negative `$811.86`, or negative `$3.03` per share. The negative flow represents consumption of the excess-asset cushion before restructuring, so cash is not counted twice.

The D distress flag becomes one in P3 and remains absorbing through P10; no later operating recovery is reassigned to another outcome.

## Period-1 construction and comparisons

P1 covers November 9, 2026 through November 8, 2027. FY2027 Q1 ended before the valuation date and the first eight days of Q2 had also elapsed. Because those actual results were not filed, P1 is built by removing the guided Q1 and eight estimated Q2 days from FY2027 and replacing them with the corresponding FY2028 portions.

The replacement fraction is:

`($4,303.5 Q1 guidance + 8/92 × $5,073.315 estimated Q2) / $23,395.5 FY2027 guidance = 20.2802157%`. [D]

The `$5,073.315` Q2 estimate applies FY2026’s Q2 revenue share, `$4,651 / $21,448`, to FY2027 guidance. FY2026 Q2 revenue comes from the [January 2026 Form 10-Q](https://www.sec.gov/Archives/edgar/data/896878/000089687826000014/intu-20260131.htm), statement of operations. Guidance comes from Intuit’s [FY2026 earnings release](https://investors.intuit.com/sec-filings/all-sec-filings/content/0000896878-26-000029/fy26q4earningspressrelease.htm), pp. 5–6.

|Outcome|Line|Model P1|Guidance or company indication|Latest-quarter annualized, excluding identified one-offs|Management target or signed-contract evidence|
|---|---|---:|---:|---:|---|
|A|Revenue|24,034.19|23,395.50 midpoint|17,416|Business 10%–15% and Consumer 4%–8% three-year targets; external AI contracts disclose no revenue guarantee|
|A|Operating margin|32.4%|31.8%–31.9%|17.64% after adding back the $293 restructuring charge|Continued margin expansion; no longer-term numeric margin target|
|A|Capex|264.38|Not guided|At least 108 physical capex; Q4 internal-software capitalization unavailable|No signed capex target|
|A|D&A|865.23|FY2027 acquired-intangible amortization approximately 633; depreciation not guided|872|No complete D&A target|
|A|Tax rate|24.0%|24% long-term company planning rate|24% normalized|24% FY2027 long-term rate|
|C|Revenue|23,826.95|23,395.50 midpoint|17,416|Same segment targets|
|C|Operating margin|31.8%|31.8%–31.9%|17.64%|Continued expansion|
|C|Capex|262.10|Not guided|At least 108|None|
|C|D&A|857.77|633 acquired amortization plus depreciation|872|None|
|C|Tax rate|24.0%|24%|24% normalized|24%|
|M|Revenue|23,658.02|23,395.50 midpoint|17,416|Same targets, but this outcome assumes later underperformance|
|M|Operating margin|31.5%|31.8%–31.9%|17.64%|Continued expansion target not sustained|
|M|Capex|260.24|Not guided|At least 108|None|
|M|D&A|851.69|633 acquired amortization plus depreciation|872|None|
|M|Tax rate|24.0%|24%|24% normalized|24%|
|E|Revenue|23,454.20|23,395.50 midpoint|17,416|P1 still reflects current guidance before structural loss becomes observable|
|E|Operating margin|29.5%|31.8%–31.9%|17.64%|Below guidance from early price and restructuring pressure|
|E|Capex|258.00|Not guided|At least 108|None|
|E|D&A|844.35|633 acquired amortization plus depreciation|872|None|
|E|Tax rate|24.0%|24%|24% normalized|24%|
|D|Revenue|22,921.03|23,395.50 midpoint|17,416|No management target supports the distress mechanism|
|D|Operating margin|27.0%|31.8%–31.9%|17.64%|Early response costs and credit losses|
|D|Capex|229.21|Not guided|At least 108|Discretionary investment begins to contract|
|D|D&A|825.16|633 acquired amortization plus depreciation|872|None|
|D|Tax rate|24.0%|24%|24% normalized|24% before losses|

The Q4 calculations use revenue `$4,354 × 4 = $17,416`, normalized operating income `($475 + $293) / $4,354 = 17.64%`, and D&A `($846 annual − $628 nine-month) × 4 = $872`. Physical capex is `($175 annual − $148 nine-month) × 4 = $108`; Q4 internal-software capitalization was not separately disclosed, making this a lower bound. [D] Sources: [FY2026 earnings release, Table A](https://investors.intuit.com/sec-filings/all-sec-filings/content/0000896878-26-000029/fy26q4earningspressrelease.htm), pp. 1–2; [April 2026 Form 10-Q](https://www.sec.gov/Archives/edgar/data/896878/000089687826000025/intu-20260430.htm), pp. 4 and 9; [FY2026 Form 10-K](https://www.sec.gov/Archives/edgar/data/896878/000089687826000037/intu-20260731.htm), statements of cash flows and Note 6.

A’s P1 revenue is 2.73% above the FY2027 midpoint because its replacement FY2028 quarter grows faster than FY2027, not because FY2027 guidance is overridden. Every P1 revenue and operating-margin figure differs by more than 10% from the annualized Q4 run rate because TurboTax and ProTax revenue is concentrated from November through April; Q4 is not representative. Capex differs from the `$108` physical-capex floor because the floor omits internal software and FY2026 total capex was `$221`.

Post-July balance-sheet treatment:

- The `$750` million August note repayment reduces opening corporate debt to `$5,949` and was already deducted in the research-stage excess-asset calculation. [D]
- Operations during the unfiled October quarter and the October dividend are not separately estimated. Their net cash effect was unavailable at the valuation date. The `$3,698` excess-asset amount is therefore a pro forma research-stage estimate, not a filed November 9 balance. [Limitation]
- No P1 cash flow earned before November 9 is counted as a future receipt.

## Assumption register

|Assumption|Definition and value|Outcomes|Evidence and uncertainty|
|---|---|---|---|
|Segment starting revenue|FY2026 recast: Business `$11,596`, Consumer `$8,584`, Mailchimp `$1,268`|All operating|FY2026 total GBS `$12,864`; Mailchimp separated beginning FY2027. [FY2026 10-K, Item 7 and segment note](https://www.sec.gov/Archives/edgar/data/896878/000089687826000037/intu-20260731.htm). [S/D]|
|FY2027 segment base|Business `$13,113`, Consumer `$9,021.5`, Mailchimp `$1,261` guidance midpoints|All operating|[Investor Day presentation](https://investors.intuit.com/_assets/_f2eb6d688566fe05c896bf7b6f0b1ea0/intuit/db/923/10406/pdf/ID_FY27_PRINT_FINAL-rev2.pdf), p. 154. [S]|
|Long-term management ranges|Business 10%–15%; Consumer 4%–8% over three years|A/C/M evidence anchor|Investor Day pp. 99 and 128. These are management targets, not model outputs. [S]|
|Business revenue drivers|A: online growth reaches 8%–10% and new channels become material; C: 4%–5% customer growth plus price/mix and service attachment; M: 0%–3% customer growth and price/mix; E: customer contraction plus price pressure|By outcome|FY2026 online paying customers grew 3% while ARPC grew 15%, showing customer growth and price/mix must be separated. Exact cohort ARPC is not disclosed, making the residual a judgment. [FY2026 10-K, GBS MD&A](https://www.sec.gov/Archives/edgar/data/896878/000089687826000037/intu-20260731.htm). [S/J]|
|Consumer revenue drivers|TurboTax share-change path, assisted-tax mix and Credit Karma attachment; displayed segment growth is the combined result|By outcome|TurboTax units fell 2%, Live revenue grew 37%, and Credit Karma grew 20% in FY2026. Product-level future price/unit bridges are not disclosed. [FY2026 earnings release, pp. 2–3](https://investors.intuit.com/sec-filings/all-sec-filings/content/0000896878-26-000029/fy26q4earningspressrelease.htm). [S/J]|
|Operating margins|A peaks at 36.0%, C at 33.5%; M fades to 27.0%; E falls to 10%–11.5%|By outcome|FY2022–FY2026 reported margins were 20.2%, 21.9%, 22.3%, 26.1%, and 27.4%; FY2027 guidance is 31.8%–31.9%. [S/D/J]|
|SBC|A/C/M: 8.6% P1, reaching 8% by P4; E rises briefly to 8.8% before reaching 8%. Included in operating expense; never added back|All operating|FY2026 was 9.6%; FY2027 implied guide is 8.7%; target 8% by FY2030. [Investor Day, p. 147](https://investors.intuit.com/_assets/_f2eb6d688566fe05c896bf7b6f0b1ea0/intuit/db/923/10406/pdf/ID_FY27_PRINT_FINAL-rev2.pdf). [S/J]|
|Tax|24% normalized effective rate|All|FY2026 GAAP rate was 24.1%; Intuit uses 24% for FY2027 planning. [FY2026 release, tax discussion](https://investors.intuit.com/sec-filings/all-sec-filings/content/0000896878-26-000029/fy26q4earningspressrelease.htm). [S/J]|
|D&A|3.6% initially, fading to 2.5%–3.5% depending on outcome|All operating|FY2026 D&A was 3.94% of revenue; expected acquired-intangible amortization is `$633`, `$613`, `$593`, `$590`, and `$506` in FY2027–FY2031. [FY2026 10-K, Note 6, p. 76](https://www.sec.gov/Archives/edgar/data/896878/000089687826000037/intu-20260731.htm). [S/J]|
|Capex|Approximately 1.0%–1.5% of revenue in continuing paths; 0.8% in E terminal period|All operating|Five-year capex/revenue ranged from 0.66% to 1.81%; FY2026 was 1.03%. [S/J]|
|Working capital|A 0.5%–0.8%; C 0.4%–0.5%; M 0.2%; E releases capital during contraction|By outcome|Five-year reported WC investment ranged from negative 4.18% to positive 3.43%, with FY2026 near zero. Volatility makes these judgments. [S/J]|
|Other reinvestment|Loan-book equity funding plus replacement platform, acquired-intangible and strategic investment; terminal ratios 5.8% A, 5.77% C, 5.1% M, 4.2% E|By outcome|FY2026 net loan-book reinvestment was `$292`; physical capex alone understates reinvestment. Exact acquisition/replacement needs are not disclosed. [S/J]|
|Operating cash|Constant `$3,000` minimum|All operating|Research-stage judgment based on historical cash, seasonality and payments/credit scale. [J]|
|Loan funding|Gross starting loan book `$1,647`; SPV funding `$970`, or 58.895%|All operating|Notes held for investment `$1,468` plus held for sale `$179`; nonrecourse facilities `$970`, secured only by SPV assets. [FY2026 10-K, Notes 4 and 7, pp. 73 and 77–78](https://www.sec.gov/Archives/edgar/data/896878/000089687826000037/intu-20260731.htm). [S/D]|
|Corporate financing share|`L = 31.5351%`; net borrowing equals L times net investment|A/C/M/E|The `$970` asset-specific facility is excluded from corporate debt under the policy. Starting corporate debt is `$7,669 − $970 = $6,699`; invested capital is `$18,992 + $6,699 − $4,448 = $21,243`. [D]|
|Interest path|4.66% P1, 4.8%, 4.9%, 5.0%, 5.1%, then 5.2%|A/C/M/E|The remaining fixed notes’ weighted coupon is approximately 4.66%; later rates reflect sustainable refinancing of the low-coupon 2027 and 2030 notes. The 10-K discloses note coupons, maturities, covenant compliance and an undrawn `$2.2` billion revolver. [FY2026 10-K, Note 7, pp. 76–78](https://www.sec.gov/Archives/edgar/data/896878/000089687826000037/intu-20260731.htm). [S/D/J]|
|D financing|No incremental lender share; `$500` repayment in P2; restructuring in P3|D|This is the outcome’s defining mechanism. Current liquidity and covenant compliance are contrary evidence and explain the 0.5% probability. [J]|
|Shares|268.236 million, constant; no buyback accretion|All|August 31 cover shares plus recent incremental dilution. [FY2026 10-K, cover and EPS note](https://www.sec.gov/Archives/edgar/data/896878/000089687826000037/intu-20260731.htm). [D]|
|Excess assets|`$3,698` added once; income removed|All|Research-stage excess cash/investment calculation after the August debt repayment and operating-cash minimum. [D/J]|

No dividend or buyback is forecast as a separate cash-flow item. Owners fund the portion of investment not provided by `L`, at the 9.29% equity hurdle and without additional shares. Acquisitions are not separate forecast items; replacement acquisition/platform spending is included in other reinvestment. If A requires materially more acquisition capital than included, A is overstated.

## Terminal economics

The September 2026 Federal Reserve projections report 2.0% longer-run real GDP growth and 2.0% PCE inflation. Compounding them gives a 4.04% nominal-economy anchor: `(1.02 × 1.02) − 1`. [Federal Reserve, September 2026 Summary of Economic Projections, Table 1](https://www.federalreserve.gov/monetarypolicy/fomcprojtabl20260916.htm). [S/D]

|ID|Terminal revenue|g|Op. margin|D&A|Capex|WC inv.|Other reinv.|Net inv.|Net borrow|Owner cash|
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
|A|67,643.42|4.00%|34.5%|1,691.09|879.36|338.22|3,923.32|3,449.81|1,087.90|14,901.84|
|C|47,015.24|3.50%|32.5%|1,269.41|564.18|188.06|2,712.78|2,195.61|692.39|9,748.39|
|M|33,145.92|3.00%|27.0%|994.38|331.46|66.29|1,690.44|1,093.82|344.94|5,796.44|
|E|23,546.97|1.50%|11.5%|824.14|188.38|0.00|988.97|353.20|111.38|1,576.40|

|ID|Terminal reinvestment rate|`g / reinvestment rate`|Balance-sheet marginal return|P10 accounting ROIC|Historical FY2026 proxy|Terminal value|
|---|---:|---:|---:|---:|---:|---:|
|A|20.23%|19.77%|19.77%|44.16%|19.34%|281,698.21|
|C|19.57%|17.89%|17.89%|37.03%|19.34%|168,366.03|
|M|16.56%|18.11%|18.11%|29.47%|19.34%|92,153.21|
|E|17.42%|8.61%|8.61%|9.46%|19.34%|20,236.22|

The balance-sheet marginal return is the increase in terminal NOPAT divided by the terminal increase in invested capital and reproduces `g / reinvestment rate`. The total accounting ROIC is higher because R&D remains expensed and acquired intangibles amortize; it is not the marginal-return assumption.

A, C and M have marginal returns above `r`. The support is limited to the structural moats classified in research:

- QuickBooks accounting, payroll, payment and accountant-workflow switching costs: accumulated ledgers, reconciliations, integrations, training and operating risk make migration costly.
- ProTax workflow switching costs: prior returns, forms, staff processes, bank products and seasonal conversion risk retain professional preparers.

Those moats were classified structural, with AI-enabled migration, open data, accountant multihoming, price deterioration and regulatory simplification as erosion channels. TurboTax familiarity, the ecosystem and Credit Karma data were outcome-dependent and do not independently support terminal excess returns. E assumes those structural benefits erode sufficiently that marginal return falls below `r`.

P10 revenue growth is within two points of `g` in every path: A 5.5% versus 4.0%, C 4.5% versus 3.5%, M 2.6% versus 3.0%, and E 1.5% versus 1.5%.

## Sensitivities

“Pre-fade ratios” holds P7 operating margin, D&A, capex, working-capital and other-reinvestment ratios in the terminal calculation while retaining the outcome’s terminal growth.

|ID|8.29% hurdle|9.29% hurdle|10.29% hurdle|No net borrowing|P7 terminal ratios|
|---|---:|---:|---:|---:|---:|
|A|828.26|664.50|553.26|628.93|685.52|
|C|538.86|446.23|380.96|425.58|462.93|
|M|344.07|294.87|258.97|286.40|316.25|
|E|120.43|110.28|102.32|108.11|108.17|
|D|0.00|0.00|0.00|0.00|n/a|

The no-borrowing sensitivity preserves and refinances opening corporate debt but sets every future `L × net investment` flow to zero; owners supply all incremental capital.

## Limitations and model findings

- Intuit does not disclose product-level acquisition cost, cohort retention, fully allocated margins, segment capital or Enterprise Suite implementation economics. Segment growth and other reinvestment therefore remain material judgments.
- P1 uses filed guidance rather than unavailable October-quarter actuals. The replacement-quarter method is internally consistent but cannot recover actual activity between July 31 and November 9.
- Mailchimp’s fully allocated profit and return on its approximately `$12 billion` purchase price remain unavailable.
- The SPV-funded loan share is held constant at 58.895%; actual forward-flow sales, facility advance rates and credit losses can change it.
- A’s numerical path also passes C, but the ordered new-channel test assigns it to A.
- M crosses E’s low-growth quantitative test without the required structural causal evidence, so it remains M.
- No new evidence contradicts the weigh-stage outcome definitions or probabilities.

Change log: this is the first stage to assign per-share values; no outcome or probability changed.

|Finding|ID|Probability before → after|Value before → after|
|---|---|---|---|
|M1|A|17.0% → 17.0%|Not previously modeled → $664.50|
|M2|C|48.0% → 48.0%|Not previously modeled → $446.23|
|M3|M|27.0% → 27.0%|Not previously modeled → $294.87|
|M4|E|7.5% → 7.5%|Not previously modeled → $110.28|
|M5|D|0.5% → 0.5%|Not previously modeled → $0 after floor|

|ID|Name|Probability|Per-share value|
|---|---|---:|---:|
|A|Agentic expansion|17.0%|$664.50|
|C|Platform compounding|48.0%|$446.23|
|M|Franchise maturity|27.0%|$294.87|
|E|Open-stack erosion|7.5%|$110.28|
|D|Funding failure|0.5%|$0.00|
|**Total**|**Probability-weighted scenario value**|**100.0%**|**$415.04**|