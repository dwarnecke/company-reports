$ErrorActionPreference = 'Stop'

# All historical currency inputs are in filed units. Sales targets are USD billions.
[decimal]$usdPerEur = 1.0704
[decimal]$gbpPerEur = 0.83885
$years = @(2019, 2020, 2021, 2022, 2023, 2024, 2025, 2026)
$sales = @(9182, 8448, 8824, 10701, 12137, 11598, 10959, 9404)
$operating = @(2375, 978, 2361, 2963, 3265, 2724, 2743, 2162)
$recurring = @(2581, 2260, 2423, 3024, 3348, 3116, 2951, 2423)
$netIncome = @(1482, 350, 1318, 2031, 2283)
$da = @(226, 350, 367, 381, 417)
$capex = @(388, 365, 433, 506, 702)
$workingCapital = @(181, 433, 54, 252, 568)
$sbc = @(40, 23, 28, 40, 44)
$purchases = @(192, 618, 131, 735, 1159)
$proceeds = @(14, 34, 15, 12, 30)
$otherIntangibles = @($null, 41, 73, 73, 48)
$brandAdditions = @($null, 227, 13, 58, 1125)
$oldCycle = [ordered]@{
    Sales = @(8575, 7945)
    'IFRS operating profit' = @(2119, 1817)
    'Recurring operating profit' = @(2231, 2056)
    'Parent net profit' = @(1172, 1016)
    'Depreciation and amortisation' = @(185, 203)
    'Cash capex' = @(304, 273)
    'Working capital investment' = @(255, 308)
    'Share-based payments' = @(38, 38)
    'Purchases of financial assets' = @(53, 79)
    'Proceeds from financial assets' = @(116, 21)
    'Other intangible additions' = @(35, 22)
    'Gross trademark additions' = @(0, 8)
}
[decimal]$ltmRevenueB = (9404 + 2234 - 2384) * $usdPerEur / 1000
[decimal]$marketLitresB = 250
[decimal]$companyCasesM = 100
[decimal]$litresPerCase = 9
[decimal]$nextCycleSalesMultiplier = 0.92
$outcomes = @(
    @{ Id = 'A'; Probability = [decimal]0.55; P5 = [decimal]11.4; P10 = [decimal]13.3; CasesM = 118; MarketLitresB = 250 },
    @{ Id = 'B'; Probability = [decimal]0.15; P5 = [decimal]13.0; P10 = [decimal]17.0; CasesM = 154; MarketLitresB = 275 },
    @{ Id = 'C'; Probability = [decimal]0.25; P5 = [decimal]8.7; P10 = [decimal]8.2; CasesM = 84; MarketLitresB = 235 },
    @{ Id = 'D'; Probability = [decimal]0.05 }
)

function Get-Factor([decimal]$multiplier, [int]$periods) {
    [decimal]$factor = 1
    for ($i = 0; $i -lt $periods; $i++) { $factor *= $multiplier }
    return $factor
}

function Get-Cagr([decimal]$start, [decimal]$end, [int]$periods) {
    [decimal]$low = 0
    [decimal]$high = 2
    [decimal]$targetFactor = $end / $start
    for ($i = 0; $i -lt 72; $i++) {
        [decimal]$mid = ($low + $high) / 2
        if ((Get-Factor $mid $periods) -lt $targetFactor) { $low = $mid }
        else { $high = $mid }
    }
    return [decimal]::Round(100 * (($low + $high) / 2 - 1), 2)
}

if ((Get-Factor 1.1 2) -ne [decimal]1.21) { throw 'Compound factor test failed' }
if ((Get-Cagr 100 121 2) -ne 10) { throw 'CAGR test failed' }
if (([decimal]100 * $usdPerEur) -ne [decimal]107.04) { throw 'Currency test failed' }

$historicalRows = [ordered]@{
    Sales = $sales
    'IFRS operating profit' = $operating
    'Recurring operating profit' = $recurring
    'Consolidated net profit' = $netIncome
    'Depreciation and amortisation' = $da
    'Cash capex' = $capex
    'Working capital cash investment' = $workingCapital
    'Cash-flow share based payment adjustment' = $sbc
    'Gross purchases of activities and financial assets' = $purchases
    'Proceeds from activities and financial assets' = $proceeds
    'Other intangible additions' = $otherIntangibles
    'Gross trademark additions' = $brandAdditions
}
'| Historical line, USDm | FY19 | FY20 | FY21 | FY22 | FY23 |'
'|---|---:|---:|---:|---:|---:|'
foreach ($entry in $historicalRows.GetEnumerator()) {
    $formatted = for ($i = 0; $i -lt 5; $i++) {
        if ($null -eq $entry.Value[$i]) { 'Unavailable' }
        else { [decimal]::Round([decimal]$entry.Value[$i] * $usdPerEur, 1) }
    }
    "| $($entry.Key) | $($formatted -join ' | ') |"
}
'| Earlier China cycle line, USDm | FY13 | FY14 |'
'|---|---:|---:|'
foreach ($entry in $oldCycle.GetEnumerator()) {
    $formatted = foreach ($value in $entry.Value) { [decimal]::Round([decimal]$value * $usdPerEur, 1) }
    "| $($entry.Key) | $($formatted -join ' | ') |"
}
$oldIf = @(100 * [decimal]2119 / 8575; 100 * [decimal]1817 / 7945)
$oldPro = @(100 * [decimal]2231 / 8575; 100 * [decimal]2056 / 7945)
"FY13/FY14 IFRS margin and two-point average: $([decimal]::Round($oldIf[0], 2)) / $([decimal]::Round($oldIf[1], 2)) / $([decimal]::Round(($oldIf[0] + $oldIf[1]) / 2, 2))%"
"FY13/FY14 recurring margin and two-point average: $([decimal]::Round($oldPro[0], 2)) / $([decimal]::Round($oldPro[1], 2)) / $([decimal]::Round(($oldPro[0] + $oldPro[1]) / 2, 2))%"
"Brown-Forman FY16-FY26 sales CAGR: $(Get-Cagr 3089 3928 10)%"
"Jameson FY16-FY26 case CAGR: $(Get-Cagr 5.7 11.4 10)%"

$ifrsMargins = @()
$recurringMargins = @()
for ($i = 0; $i -lt $years.Length; $i++) {
    $ifrsMargins += 100 * [decimal]$operating[$i] / $sales[$i]
    $recurringMargins += 100 * [decimal]$recurring[$i] / $sales[$i]
    "FY$($years[$i]) IFRS and recurring operating margins: $([decimal]::Round($ifrsMargins[$i], 2))% and $([decimal]::Round($recurringMargins[$i], 2))%"
}
"FY19-FY22 average IFRS and recurring margins: $([decimal]::Round(($ifrsMargins[0] + $ifrsMargins[1] + $ifrsMargins[2] + $ifrsMargins[3]) / 4, 2))% and $([decimal]::Round(($recurringMargins[0] + $recurringMargins[1] + $recurringMargins[2] + $recurringMargins[3]) / 4, 2))%"
"FY23-FY26 average IFRS and recurring margins: $([decimal]::Round(($ifrsMargins[4] + $ifrsMargins[5] + $ifrsMargins[6] + $ifrsMargins[7]) / 4, 2))% and $([decimal]::Round(($recurringMargins[4] + $recurringMargins[5] + $recurringMargins[6] + $recurringMargins[7]) / 4, 2))%"
"Historical revenue growth rates FY19-26, FY20-23, FY23-26, FY16-26: $(Get-Cagr 9182 9404 7)%, $(Get-Cagr 8448 12137 3)%, $(Get-Cagr 12137 9404 3)%, $(Get-Cagr 8682 9404 10)%"
"COVID reported sales drawdown: $([decimal]::Round((1 - [decimal]8448 / 9182) * 100, 2))%"
"Recent cumulative organic drawdown using fiscal headline rates: $([decimal]::Round((1 - [decimal]0.99 * [decimal]0.97 * [decimal]0.961) * 100, 2))%"
"US spirits realised supplier value per case 2025: $([decimal]::Round([decimal]36400 / 318.1, 2)) USD. Change in value per case: $([decimal]::Round(([decimal]0.978 / 1.019 - 1) * 100, 2))%"
"Pernod international strategic brands realised value per case FY26 and FY25: $([decimal]::Round(6096 * $usdPerEur / 56.1, 2)) / $([decimal]::Round(6714 * $usdPerEur / 56.7, 2)) USD"
"Scotch 2020 and 2022-to-2025 change in export value per bottle: $([decimal]::Round(([decimal]0.77 / 0.87 - 1) * 100, 2))% and $([decimal]::Round((([decimal]5.3 / 1.34) / ([decimal]6.2 / 1.67) - 1) * 100, 2))%"
"GBPbn Scotch 2019, 2020, 2022 and 2025 converted to USDbn: $((@(4.9, 3.8, 6.2, 5.3) | ForEach-Object { [decimal]::Round([decimal]$_ * $usdPerEur / $gbpPerEur, 2) }) -join ' / ')"
"Group unit share proxy today: $([decimal]::Round($companyCasesM * $litresPerCase / ($marketLitresB * 1000) * 100, 3))%"
[decimal]$probabilitySum = 0
foreach ($outcome in $outcomes) {
    $probabilitySum += $outcome.Probability
    if ($null -eq $outcome.P5) { continue }
    $volumeShare = [decimal]::Round([decimal]$outcome.CasesM * $litresPerCase / ($outcome.MarketLitresB * 1000) * 100, 3)
    $caseRealisation = [decimal]::Round($outcome.P10 * 1000 / $outcome.CasesM, 2)
    # Illustrate the historical drawdown between the two anchors, keeping the endpoints fixed.
    $underlyingGrowth = Get-Cagr $outcome.P5 ($outcome.P10 / $nextCycleSalesMultiplier) 4
    "Outcome $($outcome.Id): P5 $($outcome.P5)bn and P10 $($outcome.P10)bn. LTM-P5 / LTM-P10 / P5-P10 CAGRs: $(Get-Cagr $ltmRevenueB $outcome.P5 5)% / $(Get-Cagr $ltmRevenueB $outcome.P10 10)% / $(Get-Cagr $outcome.P5 $outcome.P10 5)%. P10 volume share: $volumeShare%. P10 sales per case: USD $caseRealisation. Implied average growth in the four remaining P5-P10 years after allowing one full year of decline: $underlyingGrowth%."
}
if ($probabilitySum -ne 1) { throw 'Probabilities must sum to one' }
"Probability sum: $probabilitySum"
