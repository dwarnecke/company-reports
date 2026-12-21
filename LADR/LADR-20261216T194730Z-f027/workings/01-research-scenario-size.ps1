$ErrorActionPreference = 'Stop'

# Amounts are USD millions unless the variable name says billions or shares.
# Ladder 2025 10-K, Q3 2026 10-Q. Historical revenue uses the financials script's definition.
[decimal]$trailingRevenue = '422.726'
[decimal]$revenue2019 = '515.762'
[decimal]$revenue2023 = '512.889'
[decimal]$revenue2025 = '381.352'
[decimal]$fundedHfi = '1640.912'
[decimal]$fundedHfs = '25.202'
[decimal]$marketTodayBillions = 749
[decimal]$marketPeriod10Billions = 1000
[decimal]$reportedShares = 125992003
[decimal]$unvestedShares = 2610928
[decimal]$quarterIncrementalShares = 786271
$buybackAmountsThousands = @(4945,8470,117,4199,3736,614,7555)
$buybackShares = @(477536,844557,11431,420139,371211,62273,808430)
$buybackAmounts2025Thousands = @(805,4151,2456,397,471,1017,477,320,131)
$buybackShares2025 = @(70506,401396,234094,36371,43020,91321,45052,30668,12111)
$buybackAmounts2024Thousands = @(647,23,189,1190,159,789,5046)
$buybackShares2024 = @(60000,2100,17590,100001,14131,69000,448369)
[decimal]$sharesYearEnd2025 = 127233559
[decimal]$commonEquitySeptember2026 = '1463.135'
[decimal]$commonEquityYearEnd2025 = '1483.926'
[decimal]$commonEquityYearEnd2024 = '1535.030'
[decimal]$commonEquityYearEnd2023 = '1533.148'
[decimal]$commonNetTtm = '98.946'
[decimal]$commonNet2025 = '64.182'
[decimal]$commonNet2024 = '108.255'
[decimal]$commonEquitySeptember2025 = '1495.979'

# Rough size inputs in order: loan interest, securities/cash interest, rents, fees and conduit gains.
$outcomes = @(
    @{Id='A'; Probability=[decimal]'0.60'; Period5=@(250,105,85,10); Period10=@(300,105,90,15); Originations10Billions=[decimal]'2.1'}
    @{Id='B'; Probability=[decimal]'0.15'; Period5=@(280,90,85,45); Period10=@(355,100,100,70); Originations10Billions=[decimal]'3.5'}
    @{Id='C'; Probability=[decimal]'0.20'; Period5=@(130,90,75,5); Period10=@(165,100,80,10); Originations10Billions=[decimal]'0.95'}
    @{Id='D'; Probability=[decimal]'0.05'; Period5=$null; Period10=$null; Originations10Billions=$null}
)

function Get-DecimalSum($values) {
    [decimal]$total = 0
    foreach ($value in $values) { $total += [decimal]$value }
    $total
}

function Get-GrowthPercent([decimal]$start, [decimal]$end, [int]$years) {
    [decimal]$target = $end / $start
    [decimal]$lower = 0
    [decimal]$upper = 2
    for ($iteration = 0; $iteration -lt 36; $iteration++) {
        [decimal]$trial = ($lower + $upper) / 2
        [decimal]$compound = 1
        for ($year = 0; $year -lt $years; $year++) { $compound *= $trial }
        if ($compound -lt $target) { $lower = $trial } else { $upper = $trial }
    }
    [decimal]::Round((($lower + $upper) / 2 - 1) * 100, 3)
}

if ((Get-GrowthPercent 100 121 2) -ne [decimal]10) { throw 'CAGR control failed.' }
$totalProbability = Get-DecimalSum ($outcomes | ForEach-Object { $_.Probability })
if ($totalProbability -ne [decimal]1) { throw 'Probabilities do not sum to one.' }

$fundedShare = 100 * ($fundedHfi + $fundedHfs) / ($marketTodayBillions * 1000)
$periodEndDiluted = $reportedShares - $unvestedShares + $quarterIncrementalShares
$buybacks = (Get-DecimalSum $buybackAmountsThousands) * 1000 / (Get-DecimalSum $buybackShares)
[pscustomobject]@{
    'CAGR control percent'=Get-GrowthPercent 100 121 2
    'Probability sum'=$totalProbability; 'Current funded share percent'=$fundedShare
    'Estimated diluted shares'=$periodEndDiluted; 'All currently issued shares ex treasury'=$reportedShares
    'Cash buyback price'=$buybacks; 'Share count change since December 2025 percent'=100 * ($reportedShares / $sharesYearEnd2025 - 1)
    '2026 nine-month buyback shares'=Get-DecimalSum $buybackShares
    'FY25 buyback price'=(Get-DecimalSum $buybackAmounts2025Thousands) * 1000 / (Get-DecimalSum $buybackShares2025)
    'FY24 buyback price'=(Get-DecimalSum $buybackAmounts2024Thousands) * 1000 / (Get-DecimalSum $buybackShares2024)
    'FY2019 to FY2025 percent per year'=Get-GrowthPercent $revenue2019 $revenue2025 6
    'FY2023 to FY2025 percent per year'=Get-GrowthPercent $revenue2023 $revenue2025 2
    '2025 to TTM growth percent'=100 * ($trailingRevenue / $revenue2025 - 1)
    'Market growth percent per year'=Get-GrowthPercent $marketTodayBillions $marketPeriod10Billions 10
    'TTM common ROE percent'=100 * $commonNetTtm / (($commonEquitySeptember2026 + $commonEquitySeptember2025) / 2)
    'FY25 common ROE percent'=100 * $commonNet2025 / (($commonEquityYearEnd2025 + $commonEquityYearEnd2024) / 2)
    'FY24 common ROE percent'=100 * $commonNet2024 / (($commonEquityYearEnd2024 + $commonEquityYearEnd2023) / 2)
} | Format-List

foreach ($outcome in $outcomes) {
    if ($null -eq $outcome.Period5) { continue }
    $period5 = Get-DecimalSum $outcome.Period5
    $period10 = Get-DecimalSum $outcome.Period10
    [pscustomobject]@{
        Id=$outcome.Id; Probability=$outcome.Probability; Period5Revenue=$period5; Period10Revenue=$period10
        'Growth to P5 percent'=Get-GrowthPercent $trailingRevenue $period5 5
        'Growth to P10 percent'=Get-GrowthPercent $trailingRevenue $period10 10
        'Growth P5 to P10 percent'=Get-GrowthPercent $period5 $period10 5
        'P10 share percent'=100 * $outcome.Originations10Billions / $marketPeriod10Billions
    }
}

$cycles = @(
    @{Name='MBA banker GFC'; Peak=[decimal]'507.65'; Trough=[decimal]'82.31'}
    @{Name='MBA banker pandemic'; Peak=[decimal]'600.60'; Trough=[decimal]'441.50'}
    @{Name='MBA banker rate reset'; Peak=[decimal]'683.23'; Trough=[decimal]'305.56'}
    @{Name='MBA all-lender pandemic'; Peak=[decimal]'713'; Trough=[decimal]'614'}
    @{Name='MBA all-lender rate reset'; Peak=[decimal]'891'; Trough=[decimal]'429'}
)
$cycles | ForEach-Object {
    [pscustomobject]@{Series=$_.Name; 'Peak $bn'=$_.Peak; 'Trough $bn'=$_.Trough; 'Decline percent'=100 * (1 - $_.Trough / $_.Peak)}
} | Format-Table -AutoSize
