$FinancialInputs = @(
    # FY25, FY24, FY23, 9M26, 9M25. Sources: AMD FY25 10-K and Q3 FY26 10-Q.
    @{ Line = 'Revenue'; Values = @(34639,25785,22680,35166,24369) }
    @{ Line = 'Operating income'; Values = @(3694,1900,401,6298,1942) }
    @{ Line = 'Net income'; Values = @(4335,1641,854,6108,2824) }
    @{ Line = 'Net income from continuing operations'; Values = @(4269,1641,854,6105,2649) }
    @{ Line = 'D&A excluding acquisition-related amortization'; Values = @(750,671,642,666,556) }
    @{ Line = 'Amortization of acquired intangibles'; Values = @(2254,2393,2811,1629,1697) }
    @{ Line = 'Capex, continuing operations'; Values = @(974,636,546,1845,752) }
    @{ Line = 'SBC'; Values = @(1638,1407,1384,1513,1152) }
    @{ Line = 'Acquisitions, cash net of cash acquired'; Values = @(1760,548,131,129,1716) }
    @{ Line = 'Long-term investment purchases'; Values = @(502,341,11,1082,432) }
    @{ Line = 'R&D expensed'; Values = @(8091,6456,5872,7728,5761) }
    @{ Line = 'Operating cash flow, continuing'; Values = @(6493,3041,1667,6523,4189) }
    @{ Line = 'Interest expense'; Values = @(131,92,106,136,95) }
)
$OperatingAssetAndLiabilityCashFlows = @(
    (-121,-2189,-11,410,-467),(-1865,-1458,339,3,883),(-1339,-580,-390,-519,-221),
    (-2894,-3543,-2061,4483,384),(-7,-1579,-259,998,-998)
)
# Date, equity, carrying debt, cash, short-term investments, in USD millions.
$CapitalInputs = @(
    @{ Date = 'FY22'; Equity = 54750; Debt = 2467; Cash = 4835; Investments = 1020 }
    @{ Date = 'FY23'; Equity = 55892; Debt = 2466; Cash = 3933; Investments = 1840 }
    @{ Date = 'FY24'; Equity = 57568; Debt = 1721; Cash = 3787; Investments = 1345 }
    @{ Date = 'FY25'; Equity = 62999; Debt = 3222; Cash = 5539; Investments = 5013 }
    @{ Date = 'Q3 FY25'; Equity = 60790; Debt = 3220; Cash = 4808; Investments = 2435 }
    @{ Date = 'Q3 FY26'; Equity = 68389; Debt = 7079; Cash = 7404; Investments = 8372 }
)
$ReferenceTax = 0.21 # Judgment for comparing operating returns, not the forecast tax rate.
$ShareInputs = @{ Basic = 1656317509; EmployeeProxy = 25000000; ClosingExchangeables = 466267; CustomerContingent = 320000000; TaalasContingent = 1473108 }
$SeptemberRevolver = 5000
$OctoberEquityInvestment = 1000
$ChinaAndHongKongFY25Revenue = 7751
$NoteInputs = @((2028,625,.04319),(2029,1250,.046),(2030,750,.02375),(2031,1500,.05),(2032,500,.03924),(2033,1000,.0525),(2036,1000,.055),(2052,500,.04393))
$SegmentInputs = @(
    @{ Name='Data Center'; FY25=16635; FY24=12579; Operating=3603; Nine26=21039; Nine25=11255 }
    @{ Name='Client and Gaming'; FY25=14550; FY24=9649; Operating=2855; Nine26=11168; Nine25=10610 }
    @{ Name='Embedded'; FY25=3454; FY24=3557; Operating=1243; Nine26=2959; Nine25=2504 }
)
$FormatProvider = [cultureinfo]::InvariantCulture

function Format-Number([double]$Value) { $Value.ToString('N0', $FormatProvider) }
function Get-Ltm($Values) { $Values[0] + $Values[3] - $Values[4] }

$WorkingCapital = foreach ($period in $OperatingAssetAndLiabilityCashFlows) { -($period | Measure-Object -Sum).Sum }
$FinancialInputs += @{ Line = 'Working-capital and other operating-asset investment'; Values = $WorkingCapital }
$Totals = @{}
foreach ($line in $FinancialInputs) { $Totals[$line.Line] = Get-Ltm $line.Values }
$OrganicDA = ($FinancialInputs | Where-Object Line -eq 'D&A excluding acquisition-related amortization').Values
$AcquiredAmortization = ($FinancialInputs | Where-Object Line -eq 'Amortization of acquired intangibles').Values
$TotalDA = for ($index = 0; $index -lt $OrganicDA.Count; $index++) { $OrganicDA[$index] + $AcquiredAmortization[$index] }
$FinancialInputs += @{ Line = 'Total D&A (D)'; Values = $TotalDA }
$FinancialTable = @(
    '| Financials, US$ million | TTM Sep 26, 2026 (D) | FY2025 (S) | FY2024 (S) | FY2023 (S) |'
    '|---|---:|---:|---:|---:|'
)
foreach ($line in $FinancialInputs) {
    $v = $line.Values
    $FinancialTable += '| {0} | {1} | {2} | {3} | {4} |' -f $line.Line,(Format-Number (Get-Ltm $v)),(Format-Number $v[0]),(Format-Number $v[1]),(Format-Number $v[2])
}
$FinancialTable += '| Selected nonrecurring items (S unless tagged) | MI308 inventory release +360 to EBIT, warrant remeasurement charge ~1,200 below EBIT, SBC-related discrete tax benefit 918 in 9M26 | MI308 net charge 440, contract-manufacturer inventory recovery 67, uncertain-tax-position release 853 | Restructuring 186, contract-manufacturer inventory loss 65, intercompany integration tax expense 373 | Licensing gain 34 in EBIT, net income includes 346 tax benefit |'
$FinancialTable | Set-Content -Encoding UTF8 (Join-Path $PSScriptRoot '01-research-financials.md')
$FinancialTable

$Capital = @{}
foreach ($point in $CapitalInputs) { $Capital[$point.Date] = $point.Equity + $point.Debt - $point.Cash - $point.Investments }
$ReturnPeriods = @(@('FY23','FY22','FY23',401),@('FY24','FY23','FY24',1900),@('FY25','FY24','FY25',3694),@('TTM','Q3 FY25','Q3 FY26',$Totals['Operating income']))
foreach ($period in $ReturnPeriods) {
    $average = ($Capital[$period[1]] + $Capital[$period[2]]) / 2
    '{0}: average invested capital {1:N1}, illustrative ROIC {2:P2}' -f $period[0],$average,($period[3] * (1-$ReferenceTax) / $average)
}
$principal = ($NoteInputs | ForEach-Object { $_[1] } | Measure-Object -Sum).Sum
$coupon = ($NoteInputs | ForEach-Object { $_[1] * $_[2] } | Measure-Object -Sum).Sum
$cash = $CapitalInputs[-1].Cash + $CapitalInputs[-1].Investments
$diluted = $ShareInputs.Basic + $ShareInputs.EmployeeProxy + $ShareInputs.ClosingExchangeables
'Debt maturity and annual coupons (USDm):'
$NoteInputs | ForEach-Object { '{0}: {1} at {2:P3}' -f $_[0],$_[1],$_[2] }
'Cash plus short-term investments {0}; net cash on principal basis {1}; reserve-adjusted cash plus revolver before operating changes and acquisition effects {2}' -f $cash,($cash-$principal),($cash+$SeptemberRevolver-$OctoberEquityInvestment)
'TTM EBIT coverage {0:N2}x on expensed interest; {1:N2}x on annual note coupons of {2:N3} USDm' -f ($Totals['Operating income'] / $Totals['Interest expense']),($Totals['Operating income'] / $coupon),$coupon
'Diluted proxy {0:N0}; ceiling with disclosed customer and Taalas contingent shares {1:N0}' -f $diluted,($diluted+$ShareInputs.CustomerContingent+$ShareInputs.TaalasContingent)
'FY25 China and Hong Kong share of reported revenue {0:P1}' -f ($ChinaAndHongKongFY25Revenue / $FinancialInputs[0].Values[0])
foreach ($segment in $SegmentInputs) { '{0} TTM {1:N0}' -f $segment.Name,($segment.FY25 + $segment.Nine26 - $segment.Nine25) }
