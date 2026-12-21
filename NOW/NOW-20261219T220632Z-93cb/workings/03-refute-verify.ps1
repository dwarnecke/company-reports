$ErrorActionPreference = 'Stop'
$shares = [decimal]'1.045986'
$q4Share = [decimal]12/92

# MarketScreener NYSE calendar annual and quarterly estimates, retrieved 2026-12-19. USD billions.
$fiscalRev = [decimal[]]@(16.225,19.248,22.747)
$fiscalIncome = [decimal[]]@(1.488,2.197,3.274)
$q428Rev = $fiscalRev[2]-[decimal]'5.257'-[decimal]'5.500'-[decimal]'5.702'
$q428Income = $fiscalIncome[2]-[decimal]'0.689'-[decimal]'0.697'-[decimal]'0.857'
$q4Rev = [decimal[]]@(4.371,5.134,$q428Rev)
$q4Income = [decimal[]]@(.427,.636,$q428Income)
$blogCash = [decimal[]]@(2.798,3.665,4.656,5.615,6.471)
$blogGrowth = [decimal]'0.03'
$blogClaims = [decimal]'1.139'
$blogShares = [decimal]'1.043011'
$reported = Import-Csv (Join-Path $PSScriptRoot '02-model-values.csv')
$outcomes = Import-Csv (Join-Path $PSScriptRoot '03-refute-values.csv')
$forecasts = Import-Csv (Join-Path $PSScriptRoot '03-refute-Series.csv')
$namePattern = '^[A-Za-z]+(?: [A-Za-z]+){1,2}$'
$roundedTotal = [decimal]0
$pSum = [decimal]0
$jsonRows = foreach ($outcome in $outcomes) {
    $p = [decimal]$outcome.Probability
    if ($outcome.Name -notmatch $namePattern -or $outcome.ID -notmatch '^[A-G]$') { throw 'Invalid outcome ID or name.' }
    $step = if ($p -ge [decimal]'0.10') { [decimal]'0.05' } else { [decimal]'0.01' }
    if ($p % $step -ne 0) { throw "Invalid probability step for $($outcome.ID)." }
    $pSum += $p
    $rounded = [Math]::Round([decimal]$outcome.Value,2)
    $roundedTotal += $p*$rounded
    $original = $reported | Where-Object ID -eq $outcome.ID
    if ([Math]::Abs([decimal]$original.Value-[decimal]$outcome.Original) -gt [decimal]'0.000000001') {
        throw "Original independent value does not match for $($outcome.ID)."
    }
    if ($outcome.ID -ne 'G') {
        $periods = @($forecasts | Where-Object ID -eq $outcome.ID)
        if ($periods.Count -ne [int]$original.Years) { throw 'Wrong forecast period count.' }
        $pv = [decimal]0
        $factor = [decimal]1
        foreach ($line in $periods) {
            $factor *= [decimal]'1.096'
            $check = [decimal]$line.NI+[decimal]$line.DA-[decimal]$line.Capex-[decimal]$line.WCI-[decimal]$line.Other+[decimal]$line.Borrow
            if ([Math]::Abs($check-[decimal]$line.OwnerCF) -gt [decimal]'0.000000001' -or
                [Math]::Abs([decimal]$line.Assets-[decimal]$line.OpLiab-[decimal]$line.Debt-[decimal]$line.Equity) -gt [decimal]'0.000000001') {
                throw "Cash flow or opening asset walk does not tie for $($outcome.ID) period $($line.T)."
            }
            $pv += $check/$factor
        }
        $investment = [decimal]'0.0325'/[decimal]$outcome.TerminalR*[decimal]$outcome.TerminalNOPAT
        if ([Math]::Abs($investment-[decimal]$outcome.TerminalInvest) -gt [decimal]'0.000000001') { throw 'Terminal reinvestment mismatch.' }
        $tv = ([decimal]$outcome.TerminalNI-$investment+[decimal]$outcome.TerminalBorrow)/[decimal]'0.0635'
        $value = ($pv+$tv/$factor+[decimal]'9.692684521739130434782608696')/$shares
        if ([Math]::Abs($value-[decimal]$outcome.Value) -gt [decimal]'0.000000001') { throw 'Corrected valuation mismatch.' }
    }
    $properties = [string]::Format([Globalization.CultureInfo]::InvariantCulture,
        '"name": "{0}", "probability": {1:F2}, "fair_value": {2:F2}', $outcome.Name, $p, $rounded)
    '  {' + $properties + '}'
}
if ([Math]::Abs($pSum-1) -gt [decimal]'0.000000001' -or $jsonRows.Count -ne 7) { throw 'Invalid probability total or number of outcomes.' }
$json = '['+[Environment]::NewLine+($jsonRows -join (','+[Environment]::NewLine))+[Environment]::NewLine+']'
$parsed = ConvertFrom-Json -InputObject $json
for ($i=0; $i -lt $outcomes.Count; $i++) {
    if (($parsed[$i].PSObject.Properties.Name -join ',') -ne 'name,probability,fair_value' -or
        $parsed[$i].name -ne $outcomes[$i].Name -or [decimal]$parsed[$i].probability -ne [decimal]$outcomes[$i].Probability -or
        [decimal]$parsed[$i].fair_value -ne [Math]::Round([decimal]$outcomes[$i].Value,2)) { throw 'Final JSON mismatch.' }
}
Set-Content -LiteralPath (Join-Path $PSScriptRoot '03-refute-outcomes.json') -Encoding ASCII -Value $json
Write-Output $json
Write-Output ('Printed weighted value: {0} -> {0:F2}' -f $roundedTotal)
$consensusRows = foreach ($t in 1..2) {
    $streetRev = $fiscalRev[$t]+$q4Share*($q4Rev[$t-1]-$q4Rev[$t])
    $streetNI = $fiscalIncome[$t]+$q4Share*($q4Income[$t-1]-$q4Income[$t])
    $weightedRev = $weightedNI = [decimal]0
    foreach ($line in ($forecasts | Where-Object T -eq $t)) {
        $probability = [decimal]($outcomes | Where-Object ID -eq $line.ID).Probability
        $weightedRev += $probability*[decimal]$line.Revenue
        $weightedNI += $probability*[decimal]$line.NI
    }
    $mode = $forecasts | Where-Object { $_.ID -eq 'A' -and $_.T -eq $t }
    $modeRev = [decimal]$mode.Revenue
    $modeNI = [decimal]$mode.NI
    $scale = ($streetRev-$modeRev)*$modeNI/$modeRev
    $gap = $streetNI-$modeNI
    [pscustomobject]@{
        P=$t; StreetRev=$streetRev; StreetNI=$streetNI; StreetEPS=$streetNI/$shares
        WeightedRev=$weightedRev; WeightedNI=$weightedNI; WeightedEPS=$weightedNI/$shares
        ARev=$modeRev; ANI=$modeNI; AEPS=$modeNI/$shares; Gap=$gap; Scale=$scale; MarginAndBasis=$gap-$scale
    }
}
$consensusRows | Export-Csv -LiteralPath (Join-Path $PSScriptRoot '03-refute-consensus.csv') -NoTypeInformation
$consensusRows | ForEach-Object {
    '{0} | {1:F3} | {2:F3} | {3:F3} | {4:F3} | {5:F3} | {6:F3} | {7:F3} | {8:F3} | {9:F3} | {10:F3} | {11:F3} | {12:F3}' -f
        $_.P,$_.StreetRev,$_.StreetNI,$_.StreetEPS,$_.WeightedRev,$_.WeightedNI,$_.WeightedEPS,$_.ARev,$_.ANI,$_.AEPS,$_.Gap,$_.Scale,$_.MarginAndBasis
}
$blogBridge = foreach ($rate in [decimal[]]@(.095,.096)) {
    $factor = [decimal]1
    $sum = [decimal]0
    foreach ($flow in $blogCash) {
        $factor *= 1+$rate
        $sum += $flow/$factor
    }
    $residual = $blogCash[-1]*(1+$blogGrowth)/($rate-$blogGrowth)/$factor
    [pscustomobject]@{
        Discount=$rate; OriginalShares=($sum+$residual-$blogClaims)/$blogShares
        RunShares=($sum+$residual-$blogClaims)/$shares
    }
}
$blogBridge | Export-Csv -LiteralPath (Join-Path $PSScriptRoot '03-refute-outside-rate-bridge.csv') -NoTypeInformation
$blogBridge | Format-Table
$operatingChecks = foreach ($outcome in ($outcomes | Where-Object ID -ne 'G')) {
    $rows = @($forecasts | Where-Object ID -eq $outcome.ID)
    $p1 = $rows[0]
    $p5 = $rows[4]
    $p10 = $rows[9]
    $last = $rows[-1]
    [pscustomobject]@{
        ID=$outcome.ID; P1Revenue=[decimal]$p1.Revenue; P1Growth=[decimal]$p1.Revenue/[decimal]'16.232'-1
        P5Revenue=[decimal]$p5.Revenue; P10Revenue=[decimal]$p10.Revenue
        P1To5IncrementalMargin=([decimal]$p5.EBIT-[decimal]$p1.EBIT)/([decimal]$p5.Revenue-[decimal]$p1.Revenue)
        P1InterestCoverage=[decimal]$p1.EBIT/[decimal]$p1.Interest
        LastInvestment=[decimal]$last.Invest; TerminalInvestment=[decimal]$outcome.TerminalInvest
    }
}
$operatingChecks | Export-Csv -LiteralPath (Join-Path $PSScriptRoot '03-refute-operating-checks.csv') -NoTypeInformation
$operatingChecks | ForEach-Object {
    '{0} | {1:F3} | {2:P1} | {3:F2} | {4:F2} | {5:P1} | {6:F2} | {7:F3} | {8:F3}' -f
        $_.ID,$_.P1Revenue,$_.P1Growth,$_.P5Revenue,$_.P10Revenue,$_.P1To5IncrementalMargin,$_.P1InterestCoverage,$_.LastInvestment,$_.TerminalInvestment
}
