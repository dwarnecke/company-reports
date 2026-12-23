$ErrorActionPreference = 'Stop'
[System.Threading.Thread]::CurrentThread.CurrentCulture = [cultureinfo]'en-US'

# Independent checks on the exported base schedules in USD millions.
$sourceFiscal2025 = 5067.220
$sourceNineMonth2026 = 4465.532
$forecastQuarter2026 = 1600.000
$forecastQ4Cash = 340.381
$forecastQ4Buybacks = 127.200
$employeeCashQuarter = 37.293 / 3
$q4Elapsed = 82.0 / 92
$rate = 0.0960
$researchSizes = @{ A=@(9500,13200); B=@(12100,21000); C=@(6400,8000); D=@(7400,10300); E=@(6000,8300) }
$bondCouponRate = @(0.03625,0.03875)
$bondFace = 500.000
$bondReportedFairValue = @(474.0,455.5)
$bondYears = @(2.46,4.46)
$forecast = Import-Csv -LiteralPath (Join-Path $PSScriptRoot '02-model-schedules.csv')
$groups = $forecast | Group-Object Outcome

if ($forecast.Count -ne 50 -or $groups.Count -ne 5) { throw 'Unexpected forecast shape.' }
foreach ($row in $forecast) {
    $accountError = [double]$row.CurrentA + [double]$row.LongA - [double]$row.Liabs - [double]$row.Debt - [double]$row.Equity
    $ownerError = [double]$row.NI - ([double]$row.Capex - [double]$row.DA + [double]$row.WC + [double]$row.Other) + [double]$row.NewDebt - [double]$row.OCF
    $pvError = [double]$row.OCF / [math]::Pow(1 + $rate,[int]$row.Year) - [double]$row.PV
    $earningsError = [double]$row.EBIT - [double]$row.Interest - [double]$row.Tax - [double]$row.NI
    foreach ($errorAmount in @($accountError,$ownerError,$pvError,$earningsError)) {
        if ([math]::Abs($errorAmount) -gt 0.000001) { throw "Row $($row.Outcome)/$($row.Year) failed the exported schedule identities." }
    }
}

'50 forecast rows pass opening-to-closing and cash flow tie-out.'
'FY2026 anchor revenue growth: {0:P3}' -f (($sourceNineMonth2026 + $forecastQuarter2026) / $sourceFiscal2025 - 1)
'Cash bridge: +{0:F3} FCF, -{1:F3} repurchases, +{2:F3} plan proceeds.' -f ($forecastQ4Cash * $q4Elapsed),($forecastQ4Buybacks * $q4Elapsed),($employeeCashQuarter * $q4Elapsed)
for ($i=0; $i -lt 2; $i++) {
    $approximateYield = ($bondCouponRate[$i] * $bondFace + ($bondFace - $bondReportedFairValue[$i]) / $bondYears[$i]) / (($bondFace + $bondReportedFairValue[$i]) / 2)
    'Approximate yield from filed Q3 note fair values (tranche {0}): {1:P2}' -f ($i+1),$approximateYield
}
foreach ($group in $groups) {
    $target = $researchSizes[$group.Name]
    $p5 = $group.Group | Where-Object { $_.Year -eq '5' }
    $p10 = $group.Group | Where-Object { $_.Year -eq '10' }
    '{0} size delta P5/P10: {1:P1} / {2:P1}; P10 growth: {3:P2}.' -f $group.Name,([double]$p5.Revenue/$target[0]-1),([double]$p10.Revenue/$target[1]-1),[double]$p10.Growth
}
