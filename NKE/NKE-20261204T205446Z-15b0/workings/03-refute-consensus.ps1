$ErrorActionPreference = 'Stop'

# USD millions, except earnings per share. The FY29 second quarter is unavailable.
[decimal]$shares = 1485.908829
[decimal]$fy29FirstHalf = 0.52
[decimal]$fy29Revenue = 43932
[decimal]$fy29NetIncome = 2656
$weights = @{ A = [decimal]0.35; B = [decimal]0.45; C = [decimal]0.15; D = [decimal]0.04; E = [decimal]0.01 }
$vendor = @(
    @{ Period = 1; Revenue = (10296d + 10095d + 10730d + 10888d); NI = (382.8d + 238.9d + 598.1d + 524.3d) },
    @{ Period = 2; Revenue = (10181d + 10080d + $fy29FirstHalf * $fy29Revenue); NI = (398.2d + 289.9d + $fy29FirstHalf * $fy29NetIncome) }
)

$schedule = Import-Csv (Join-Path $PSScriptRoot '03-refute-corrected-annual.csv')
$series = foreach ($estimate in $vendor) {
    $periodRows = @($schedule | Where-Object { [int]$_.Period -eq $estimate.Period })
    $mostLikely = $periodRows | Where-Object ID -eq B
    if ($periodRows.Count -ne 4 -or !$mostLikely) { throw 'Missing period or most likely outcome' }
    [decimal]$weightedRevenue = 0
    [decimal]$weightedNI = 0
    foreach ($row in $periodRows) {
        $weightedRevenue += $weights[$row.ID] * [decimal]$row.Revenue
        $weightedNI += $weights[$row.ID] * [decimal]$row.NI
    }
    [decimal]$caseRevenue = $mostLikely.Revenue
    [decimal]$caseNI = $mostLikely.NI
    [decimal]$gap = $estimate.NI - $caseNI
    [decimal]$scale = ($estimate.Revenue - $caseRevenue) * $caseNI / $caseRevenue
    [pscustomobject]@{ Period = $estimate.Period; Series = 'Rebased consensus'; Revenue = $estimate.Revenue; NI = $estimate.NI; EPS = $estimate.NI / $shares }
    [pscustomobject]@{ Period = $estimate.Period; Series = 'Probability-weighted model'; Revenue = $weightedRevenue; NI = $weightedNI; EPS = $weightedNI / $shares }
    [pscustomobject]@{ Period = $estimate.Period; Series = 'B - Western Repair'; Revenue = $caseRevenue; NI = $caseNI; EPS = $caseNI / $shares }
    [pscustomobject]@{ Period = $estimate.Period; Series = 'Consensus less B'; Revenue = $estimate.Revenue - $caseRevenue; NI = $gap; EPS = $gap / $shares; Scale = $scale; BasisPlusMargin = $gap - $scale }
}
$series | Select-Object Period, Series, Revenue, NI, EPS, Scale, BasisPlusMargin |
    Export-Csv (Join-Path $PSScriptRoot '03-refute-consensus.csv') -NoTypeInformation
$series | Select-Object Period, Series, Revenue, NI, EPS, Scale, BasisPlusMargin | Format-Table -AutoSize
