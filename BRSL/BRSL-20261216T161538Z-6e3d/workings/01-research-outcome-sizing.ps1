$ErrorActionPreference = 'Stop'

# USD billions except when explicitly labeled. Industry figures are ticket-sales equivalents.
$baseRevenue = [decimal]'2.446'
$fy23Revenue = [decimal]'2.529'
$fy25Revenue = [decimal]'2.511'
$fy23BeforeLicense = [decimal]'2.728'
$ltmBeforeLicense = [decimal]'2.815'
$usTraditional = [decimal]'98.7808'
$majorUSWagers = @('9.70', '9.20', '7.86', '7.77', '5.40')
$eurUsd = [decimal]'1.0704'
$scratchWagersEUR = [decimal]'12.9'
$italyPriorCoveredUSD = [decimal]'21.4'
$scratchPriorUSD = [decimal]'12.86'
$italyOtherWagersUSD = [decimal]'13.8'
$scratchExtensionEUR = [decimal]188  # millions
$marketGrowth = [decimal]'0.03'
$digitalIncrementalWagers = [decimal]12
$texasToday = [decimal]'7.86'

$cases = @(
    [pscustomobject]@{ Id = 'A'; P = [decimal]'.45'; R5 = [decimal]'3.00'; R10 = [decimal]'3.55' }
    [pscustomobject]@{ Id = 'B'; P = [decimal]'.15'; R5 = [decimal]'3.45'; R10 = [decimal]'4.55' }
    [pscustomobject]@{ Id = 'C'; P = [decimal]'.20'; R5 = [decimal]'2.50'; R10 = [decimal]'2.95' }
    [pscustomobject]@{ Id = 'D'; P = [decimal]'.10'; R5 = [decimal]'3.00'; R10 = [decimal]'3.15' }
    [pscustomobject]@{ Id = 'E'; P = [decimal]'.05'; R5 = $null; R10 = $null }
    [pscustomobject]@{ Id = 'F'; P = [decimal]'.05'; R5 = [decimal]'2.85'; R10 = [decimal]'3.35' }
)

function Get-GrowthFactor([decimal]$Rate, [int]$Years) {
    $result = [decimal]1
    for ($year = 0; $year -lt $Years; $year++) { $result *= 1 + $Rate }
    $result
}

function Get-Cagr([decimal]$Start, [decimal]$End, [int]$Years) {
    $low = [decimal]'-.99'
    $high = [decimal]1
    for ($step = 0; $step -lt 40; $step++) {
        $mid = ($low + $high) / 2
        if ($Start * (Get-GrowthFactor $mid $Years) -lt $End) { $low = $mid } else { $high = $mid }
    }
    ($low + $high) / 2
}

if ((Get-GrowthFactor ([decimal]'.10') 2) -ne [decimal]'1.21') { throw 'Decimal check failed.' }
$usCovered = [decimal]0
foreach ($wagers in $majorUSWagers) { $usCovered += [decimal]$wagers }
$scratch = $scratchWagersEUR * $eurUsd
$lotto = $italyPriorCoveredUSD - $scratchPriorUSD
$marketToday = $usTraditional + $scratch + $lotto + $italyOtherWagersUSD
$footprintToday = $usCovered + $scratch + $lotto
$factor = Get-GrowthFactor $marketGrowth 10
$market10 = $marketToday * $factor
$footprint10 = $footprintToday * $factor
$markets = @{ A = $market10; B = $market10; C = $market10; D = $market10; F = $market10 - $texasToday * $factor }
$footprints = @{
    A = $footprint10
    B = $footprint10 + $digitalIncrementalWagers
    C = $footprint10 - $scratch * $factor
    D = $footprint10 - $lotto * $factor
    F = $footprint10 - $texasToday * $factor
}

'Draft extension, USD millions, total/BRSL share: {0:N2} / {1:N2}' -f ($scratchExtensionEUR * $eurUsd), ($scratchExtensionEUR * $eurUsd * [decimal]'.64')
'Today core market/covered stakes/share: {0:N2} / {1:N2} / {2:P1}' -f $marketToday, $footprintToday, ($footprintToday / $marketToday)
'FY2023 to FY2025 CAGR: {0:P2}' -f (Get-Cagr $fy23Revenue $fy25Revenue 2)
'FY2023 to TTM before licence amortization compound growth over 2.75 years: {0:P2}' -f (Get-Cagr ([decimal]1) (Get-GrowthFactor (($ltmBeforeLicense / $fy23BeforeLicense) - 1) 4) 11)
$probability = [decimal]0
foreach ($case in $cases) {
    $probability += $case.P
    if ($null -ne $case.R5) {
        '{0} p={1:N2}, revenue {2:N2} / {3:N2}, CAGR to 5 {4:P1}, to 10 {5:P1}, P5-10 {6:P1}, market {7:N2}, covered {8:N2}, share {9:P1}' -f $case.Id, $case.P, $case.R5, $case.R10, (Get-Cagr $baseRevenue $case.R5 5), (Get-Cagr $baseRevenue $case.R10 10), (Get-Cagr $case.R5 $case.R10 5), $markets[$case.Id], $footprints[$case.Id], ($footprints[$case.Id] / $markets[$case.Id])
    }
}
if ($probability -ne [decimal]1) { throw 'Probabilities must add to one.' }
'Total probability: {0:N2}' -f $probability
