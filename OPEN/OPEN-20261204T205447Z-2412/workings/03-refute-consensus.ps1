[CmdletBinding()]
param()

$ErrorActionPreference = 'Stop'

# MarketScreener, OPEN annual and quarterly results, retrieved 2026-12-04.
# Millions of U.S. dollars. FY28 Q4 is unavailable. Use its annual daily rate.
$fiscal2027 = @{ Revenue=[decimal]6772; NI=[decimal]-539 }
$fiscal2028 = @{ Revenue=[decimal]9015; NI=[decimal]-457 }
$quarter2026 = @{ Revenue=[decimal]1057; NI=[decimal]-210 }
$quarter2027 = @{ Revenue=[decimal]1552; NI=[decimal]-146 }
$valuation = [datetime]'2026-12-04'
$shares = [decimal]987.908759
$periods = 2
$expectedJsonCents = [decimal]0.11

$stub = [decimal](([datetime]'2026-12-31'-$valuation).Days)
$quarterDays = [decimal]92
$leapYearDays = [decimal]366
$rebase = @(
    @{
        Revenue=$fiscal2027.Revenue+($quarter2026.Revenue-$quarter2027.Revenue)*$stub/$quarterDays
        NI=$fiscal2027.NI+($quarter2026.NI-$quarter2027.NI)*$stub/$quarterDays
    }
    @{
        Revenue=$fiscal2028.Revenue*(1-$stub/$leapYearDays)+$quarter2027.Revenue*$stub/$quarterDays
        NI=$fiscal2028.NI*(1-$stub/$leapYearDays)+$quarter2027.NI*$stub/$quarterDays
    }
)
$results = & (Join-Path $PSScriptRoot '03-refute-recompute.ps1')
$corrected = $results | Where-Object Case -eq 'Correct R'
$ongoing = @($corrected.Outcomes | Where-Object Id -ne 'E')
$mostLikely = $ongoing | Sort-Object Prob -Descending | Select-Object -First 1
$goProbability = [decimal]0
foreach ($item in $ongoing) { $goProbability += $item.Prob }

for ($period = 1; $period -le $periods; $period++) {
    $i = $period-1
    $a = $rebase[$i]
    $c = $mostLikely.Rows[$i]
    $weightedSales = [decimal]0
    $weightedNi = [decimal]0
    foreach ($item in $ongoing) {
        $weightedSales += $item.Prob*$item.Rows[$i].Revenue
        $weightedNi += $item.Prob*$item.Rows[$i].NI
    }
    $gap = $a.NI-$c.NI
    $scale = ($a.Revenue-$c.Revenue)*$c.NI/$c.Revenue
    $combined = $gap-$scale
    [pscustomobject]@{
        P=$period; Date=$valuation.AddYears($period).ToString('yyyy-MM-dd')
        ConsensusRevenue=$a.Revenue; ConsensusNi=$a.NI; ConsensusEps=$a.NI/$shares
        ModelRevenue=$weightedSales/$goProbability; ModelNi=$weightedNi/$goProbability; ModelEps=$weightedNi/$goProbability/$shares
        KnownRevenue=$weightedSales; KnownNi=$weightedNi; KnownEps=$weightedNi/$shares
        MostLikely=$mostLikely.Id; LikelyRevenue=$c.Revenue; LikelyNi=$c.NI; LikelyEps=$c.NI/$shares
        Gap=$gap; Scale=$scale; MissingBasisAndMargin=$combined
    } | Format-List | Out-Host
}

$probability = [decimal]0
$weighted = [decimal]0
$jsonLines = foreach ($item in $corrected.Outcomes) {
    if ($item.Prob -ge [decimal]0.10 -and ($item.Prob % [decimal]0.05) -ne 0) { throw 'Invalid probability step' }
    if (($item.Prob % [decimal]0.01) -ne 0 -or !$item.Id -or !$item.Name) { throw 'Incomplete outcome' }
    $cents = [Math]::Round($item.Value,2,[MidpointRounding]::AwayFromZero)
    $probability += $item.Prob
    $weighted += $item.Prob*$cents
    $invariant = [Globalization.CultureInfo]::InvariantCulture
    '  {{"name": {0}, "probability": {1}, "fair_value": {2}}}' -f
        (ConvertTo-Json $item.Name -Compress), $item.Prob.ToString('0.00',$invariant), $cents.ToString('0.00',$invariant)
}
$json = "[`n" + ($jsonLines -join ",`n") + "`n]"
$decoded = ConvertFrom-Json -InputObject $json
if ($probability -ne [decimal]1 -or $decoded.Count -ne $corrected.Outcomes.Count) {
    throw "Invalid outcome table with probability $probability and $($decoded.Count) decoded entries"
}
for ($i = 0; $i -lt $decoded.Count; $i++) {
    $item = $corrected.Outcomes[$i]
    $entry = $decoded[$i]
    if (($entry.PSObject.Properties.Name -join ',') -ne 'name,probability,fair_value' -or
        $entry.name -ne $item.Name -or [decimal]$entry.probability -ne $item.Prob -or
        [decimal]$entry.fair_value -ne [Math]::Round($item.Value,2,[MidpointRounding]::AwayFromZero)) {
        throw "JSON mismatch for $($item.Id)"
    }
}
$rounded = [Math]::Round($weighted,2,[MidpointRounding]::AwayFromZero)
if ($rounded -ne $expectedJsonCents) { throw "Printed table weighted value changed to $rounded" }
"Probability $probability, weighted from printed outcomes $weighted, reported weighted $rounded"
$json
