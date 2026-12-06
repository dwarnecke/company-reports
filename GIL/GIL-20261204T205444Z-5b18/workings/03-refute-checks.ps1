$ErrorActionPreference = 'Stop'

# S&P Global forecasts as displayed by Simply Wall St, December 2, 2026, USD millions.
$forecastSales = @(5449d,5431d,5552d)
$forecastIncome = @(308d,640d,730d)
$nineMonthsSales = 4215.067d
$nineMonthsContinuingIncome = 288.474d
$correctedShares = 185.236126d
$adjustedQ4EpsDiagnostic = 0.49d
$adjustedFY27EpsDiagnostic = 4.08d
$marketTarget = 49.88d
$rate = 0.0970d

$values = @(Import-Csv -LiteralPath (Join-Path $PSScriptRoot '03-refute-recomputed.csv'))
$annual = @(Import-Csv -LiteralPath (Join-Path $PSScriptRoot '03-refute-annual.csv'))
$invariant = [Globalization.CultureInfo]::InvariantCulture
$probability = 0d
$printedWeighted = 0d
$lines = foreach ($v in $values) {
    $p = [decimal]$v.Probability
    $value = [math]::Round([decimal]$v.Corrected, 2, [MidpointRounding]::AwayFromZero)
    $probability += $p
    $printedWeighted += $p * $value
    if ($p -lt 0d -or $p -gt 1d -or ($p -ge .10d -and $p % .05d -ne 0d) -or $p % .01d -ne 0d) {
        throw "Invalid probability for $($v.ID)"
    }
    if (-not $v.ID -or -not $v.Name) { throw 'Missing outcome label' }
    '  {{"name": {0}, "probability": {1}, "fair_value": {2}}}' -f (ConvertTo-Json -InputObject $v.Name -Compress), $p.ToString('0.00',$invariant), $value.ToString('0.00',$invariant)
}
if ([math]::Abs($probability - 1d) -gt .000000001d) { throw 'Probability check failed' }
$jsonText = "[`n" + ($lines -join ",`n") + "`n]"
$parsed = @(ConvertFrom-Json -InputObject $jsonText)
if ($parsed.Count -eq 1 -and $parsed[0] -is [array]) { $parsed = $parsed[0] }
if ($parsed.Count -ne $values.Count) { throw 'Wrong number of outcomes in JSON' }
for ($i = 0; $i -lt $values.Count; $i++) {
    if (($parsed[$i].PSObject.Properties.Name -join ',') -ne 'name,probability,fair_value' -or
        $parsed[$i].name -ne $values[$i].Name -or
        [decimal]$parsed[$i].probability -ne [decimal]$values[$i].Probability -or
        [decimal]$parsed[$i].fair_value -ne [math]::Round([decimal]$values[$i].Corrected,2,[MidpointRounding]::AwayFromZero)) {
        throw "JSON validation failed at row $($i + 1)"
    }
}
"Probabilities: $probability. Weighted from printed values: $printedWeighted"
$jsonText | Set-Content -LiteralPath (Join-Path $PSScriptRoot '03-refute-validated-outcomes.json') -Encoding ASCII
$jsonText

$ongoingProbability = 1d - [decimal]($values | Where-Object ID -eq 'E').Probability
$sales = @(
    (($forecastSales[0] - $nineMonthsSales) * 30d / 98d + $forecastSales[1] * 335d / 364d)
    ($forecastSales[1] * 29d / 364d + $forecastSales[2] * 337d / 364d)
)
$income = @(
    (($forecastIncome[0] - $nineMonthsContinuingIncome) * 30d / 98d + $forecastIncome[1] * 335d / 364d)
    ($forecastIncome[1] * 29d / 364d + $forecastIncome[2] * 337d / 364d)
)
$consensus = for ($period = 1; $period -le 2; $period++) {
    $ourSales = 0d
    $ourIncome = 0d
    foreach ($record in ($annual | Where-Object P -eq $period)) {
        $p = [decimal]($values | Where-Object ID -eq $record.ID).Probability
        $ourSales += $p * [decimal]$record.Revenue / $ongoingProbability
        $ourIncome += $p * [decimal]$record.NI / $ongoingProbability
    }
    $outsideSales = $sales[$period - 1]
    $outsideIncome = $income[$period - 1]
    $scale = ($outsideSales - $ourSales) * $ourIncome / $ourSales
    $gap = $outsideIncome - $ourIncome
    [pscustomobject]@{ Period=$period; ModelSales=$ourSales; ModelIncome=$ourIncome; ModelEps=$ourIncome/$correctedShares
        ConsensusSales=$outsideSales; ConsensusIncome=$outsideIncome; ConsensusEps=$outsideIncome/$correctedShares
        Gap=$gap; Scale=$scale; MarginAndBasis=$gap-$scale }
}
$consensus | Format-List
'P1 adjusted EPS diagnostic: {0:F5}. One-year target before expected distributions, discounted at r: {1:F5}.' -f `
    ($adjustedQ4EpsDiagnostic * 30d / 98d + $adjustedFY27EpsDiagnostic * 335d / 364d), ($marketTarget / (1d + $rate))
$consensus | Export-Csv -LiteralPath (Join-Path $PSScriptRoot '03-refute-consensus.csv') -NoTypeInformation
