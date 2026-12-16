param([switch]$Export)
$ErrorActionPreference='Stop'

# MarketScreener projected annual and quarterly income statement, December 16.
$annual=@{
    2027=@{Revenue=3966d; Net=112.8d; EBIT=188.7d}
    2028=@{Revenue=4181d; Net=167.8d; EBIT=265.8d}
}
$q4=@{
    2026=@{Revenue=963.8d; Net=12.01d}
    2027=@{Revenue=1007d; Net=38.95d}
    2028=@{Revenue=(4181d-962.1d-1014d-1056d); Net=(167.8d-28.6d-38.6d-46.2d)}
}
$stub=15d/92d
$shares=60.305156d
$final=Import-Csv "$PSScriptRoot/03-refute-values.csv"
$schedule=Import-Csv "$PSScriptRoot/03-refute-schedules.csv"
$report=foreach ($i in 1..2) {
    $y=2026+$i
    $consensusRev=$annual[$y].Revenue+($q4[$y-1].Revenue-$q4[$y].Revenue)*$stub
    $consensusNet=$annual[$y].Net+($q4[$y-1].Net-$q4[$y].Net)*$stub
    $primary=$schedule | Where-Object { $_.ID -eq 'A' -and $_.P -eq $i }
    $primaryRev=[decimal]$primary.Revenue
    $primaryNet=[decimal]$primary.NI
    $weightedRev=0d
    $weightedNet=0d
    foreach ($record in $schedule | Where-Object P -eq "$i") {
        $weight=[decimal]($final | Where-Object ID -eq $record.ID).Prob
        $weightedRev+=$weight*[decimal]$record.Revenue
        $weightedNet+=$weight*[decimal]$record.NI
    }
    $survival=1d-[decimal]($final | Where-Object ID -eq 'E').Prob
    $scale=($consensusRev-$primaryRev)*$primaryNet/$primaryRev
    [pscustomobject]@{
        Period=$i; ConsensusRevenue=$consensusRev; ConsensusNet=$consensusNet; ConsensusEPS=($consensusNet/$shares)
        ModelARevenue=$primaryRev; ModelANet=$primaryNet; ModelAEPS=($primaryNet/$shares)
        WeightedRevenue=$weightedRev; WeightedNet=$weightedNet; WeightedEPS=($weightedNet/$shares)
        ConditionalRevenue=($weightedRev/$survival); ConditionalNet=($weightedNet/$survival)
        ConditionalEPS=($weightedNet/$survival/$shares)
        NetGap=($consensusNet-$primaryNet); Scale=$scale
        Unallocated=($consensusNet-$primaryNet-$scale)
    }
}
$outcomes=@(foreach ($item in $final) {
    $prob=[decimal]$item.Prob
    if ($prob -ge .1d -and $prob % .05d -ne 0d) { throw "Invalid probability step $prob" }
    if ($prob -lt .1d -and $prob % .01d -ne 0d) { throw "Invalid probability step $prob" }
    if (-not $item.ID -or -not $item.Name) { throw 'Incomplete outcome record' }
    [pscustomobject][ordered]@{name=$item.Name; probability=$prob; fair_value=[math]::Round([decimal]$item.Value,2)}
})
$locale=[Globalization.CultureInfo]::InvariantCulture
$jsonLines=foreach ($item in $outcomes) {
    $safeName=ConvertTo-Json -InputObject $item.name -Compress
    '  {{"name": {0}, "probability": {1}, "fair_value": {2}}}' -f $safeName,
        $item.probability.ToString('0.00',$locale), $item.fair_value.ToString('0.00',$locale)
}
$json="["+[Environment]::NewLine+($jsonLines -join (','+[Environment]::NewLine))+[Environment]::NewLine+"]"
$parsed=ConvertFrom-Json $json
$sum=0d
$value=0d
foreach ($item in $parsed) {
    if (($item.PSObject.Properties.Name -join ',') -ne 'name,probability,fair_value') { throw 'Outcome JSON schema' }
    $sum+=[decimal]$item.probability
    $value+=[decimal]$item.probability*[decimal]$item.fair_value
}
if ([math]::Abs($sum-1d) -gt .000000001d -or [math]::Round($value,2) -ne 16.88d) { throw 'Final arithmetic check' }
$report | Format-List
'Total from printed outcome rows = {0:N4}' -f $value
$json
if ($Export) {
    $report | Export-Csv "$PSScriptRoot/03-refute-consensus.csv" -NoTypeInformation
    $json | Set-Content "$PSScriptRoot/03-refute-outcomes-verified.json" -Encoding UTF8
}
