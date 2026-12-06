$ErrorActionPreference = 'Stop'
# USD millions; Autodesk FY09, FY11, FY21 and FY23 Forms 10-K.
$History = @"
Year,Revenue,EBIT,Net,DandA,Capex,SBC,Receivable,Prepaid,Payable,DeferredRevenue,Acquisitions,Intangibles
2008,2171.9,445.6,356.2,61.3,43.3,99.3,-78.3,-13.6,81.4,125.6,114.5,
2009,2315.2,244.5,183.6,91.8,78.4,89.5,81.8,-7.8,-93.6,40.8,364.5,
2010,1713.7,65.6,58.0,111.5,39.0,93.6,37.3,4.4,-80.3,-34.0,18.8,
2011,1951.8,271.4,212.0,105.4,28.3,80.7,-40.7,-12.9,83.7,71.5,13.5,
2020,3274.3,343.0,214.5,127.3,53.2,362.4,-178.5,58.5,-90.8,916.7,0,0
2021,3790,629,1208,124,91,398,13,-56,130,344,246,5
2022,4386,618,497,148,56,555,-66,-134,10,419,1250,11
2023,5005,989,823,150,40,657,-247,-3,-5,798,96,6
"@
$History = $History | ConvertFrom-Csv
# Census via FRED PNRESCON, December 1 2026 vintage; monthly nonadjusted USD millions.
$Spending = @"
Year,Spending
2019,35406
2019,35761
2019,38188
2019,39693
2019,41651
2019,42829
2019,43573
2019,44783
2019,44878
2019,45572
2019,44696
2019,43110
2020,40666
2020,40587
2020,41583
2020,41091
2020,41461
2020,42683
2020,42289
2020,41567
2020,41803
2020,42088
2020,40322
2020,39504
2021,37671
2021,37281
2021,40181
2021,40602
2021,40933
2021,42441
2021,42446
2021,42661
2021,43073
2021,43450
2021,43353
2021,42460
2022,41347
2022,42131
2022,44876
2022,47277
2022,48493
2022,50235
2022,51528
2022,52762
2022,54178
2022,54627
2022,54688
2022,54324
"@
$Spending = $Spending | ConvertFrom-Csv
$Notes = @{ 2027 = 17.5; 2029 = 25.25; 2030 = 14.25; 2031 = 24; 2033 = 28.25; 2035 = 26.5 }
$CPPayout = [decimal]43
$TTMOperatingIncome = [decimal]2122
$MaintainXNetPrice = [decimal]3538
$MaintainXQ3Revenue = [decimal]33
function Get-Percent([decimal]$Value, [decimal]$Base) {
    [decimal]::Round(100 * $Value / $Base, 2)
}
'| FY | Revenue | EBIT | Net income | D&A | Capex | SBC | WC investment | Acquisitions | Bought intangibles | EBIT % |'
'|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|'
foreach ($Row in $History) {
    $WorkingCapital = -([decimal]$Row.Receivable + [decimal]$Row.Prepaid + [decimal]$Row.Payable + [decimal]$Row.DeferredRevenue)
    $Margin = Get-Percent $Row.EBIT $Row.Revenue
    "| $($Row.Year) | $($Row.Revenue) | $($Row.EBIT) | $($Row.Net) | $($Row.DandA) | $($Row.Capex) | $($Row.SBC) | $WorkingCapital | $($Row.Acquisitions) | $($Row.Intangibles) | $Margin% |"
}
foreach ($Window in @(@(2009, 2010), @(2020, 2021, 2022))) {
    [decimal]$MarginSum = 0
    foreach ($Year in $Window) {
        $Row = $History | Where-Object { [int]$_.Year -eq $Year }
        $MarginSum += 100 * [decimal]$Row.EBIT / [decimal]$Row.Revenue
    }
    "Average operating margin FY$($Window[0]) through FY$($Window[-1]): $([decimal]::Round($MarginSum / $Window.Count, 2))%"
}
$Totals = @{}
foreach ($Year in 2019..2022) {
    $Months = @($Spending | Where-Object { [int]$_.Year -eq $Year })
    if ($Months.Count -ne 12) { throw "Missing spending data for $Year." }
    [decimal]$Total = 0
    foreach ($Month in $Months) { $Total += [decimal]$Month.Spending }
    $Totals[$Year] = $Total
    "Private nonresidential construction nominal in $Year = $Total"
}
"2019 to 2021 change = $(Get-Percent ($Totals[2021] - $Totals[2019]) $Totals[2019])%"
"FY09 to FY10 Autodesk revenue change = $(Get-Percent ([decimal]1713.7 - [decimal]2315.2) 2315.2)%"
$DebtInterest = $CPPayout
foreach ($CouponCash in $Notes.Values) { $DebtInterest += [decimal]$CouponCash }
"Annual note coupons plus current CP rate = $DebtInterest"
"EBIT / run-rate interest = $([decimal]::Round($TTMOperatingIncome / $DebtInterest, 2))"
"MaintainX price / Q3 revenue annualized = $([decimal]::Round($MaintainXNetPrice / ($MaintainXQ3Revenue * 4), 1))"
