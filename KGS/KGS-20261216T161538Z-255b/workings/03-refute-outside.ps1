$ErrorActionPreference='Stop'

# Outside views are diagnostics. This script reads completed model output and cannot change the DCF.
# MarketScreener, Projected Income Statement (annual and quarterly), retrieved 2026-12-16.
$calendar = @{ Q426=@(387.1,64.72); FY27=@(1707,285.4); Q427=@(438.5,66.65); FY28=@(1988,391.2) }
$shares = [decimal]102.295475
$modelRate = [decimal]0.0946
# Simply Wall St 2 Stage FCFE, data as of 2026-12-15. The last printed FCFs are rounded to billions,
# so reconstruct all flows from the more precise printed present-value column.
$externalRate=[decimal]0.0892
$externalPV=@(-206.4,-136.8,19.6,168.6,261.6,358.9,447.5,518.6,569.1,600.1)
$externalTV=[decimal]29200
$publishedOutsideValue=[decimal]148.33

$model = Import-Csv (Join-Path $PSScriptRoot '03-refute-schedules.csv')
$outcome = Import-Csv (Join-Path $PSScriptRoot '03-refute-values.csv')
$forecast=@{
    1=@( ([decimal]$calendar.Q426[0]*15/92+[decimal]$calendar.FY27[0]*350/365), ([decimal]$calendar.Q426[1]*15/92+[decimal]$calendar.FY27[1]*350/365) )
    2=@( ([decimal]$calendar.Q427[0]*15/92+[decimal]$calendar.FY28[0]*351/366), ([decimal]$calendar.Q427[1]*15/92+[decimal]$calendar.FY28[1]*351/366) )
}
foreach ($period in 1..2) {
    $a=$model | Where-Object { $_.ID -eq 'A' -and [int]$_.P -eq $period }
    [decimal]$totalRev=0; [decimal]$totalNI=0; [decimal]$coverage=0
    foreach ($case in $model | Where-Object { [int]$_.P -eq $period }) {
        $p=[decimal]($outcome | Where-Object ID -eq $case.ID).Probability
        $totalRev+=[decimal]$case.Revenue*$p
        $totalNI+=[decimal]$case.NI*$p
        $coverage+=$p
    }
    $rev=[decimal]$forecast[$period][0]
    $ni=[decimal]$forecast[$period][1]
    $gap=$ni-[decimal]$a.NI
    $scale=($rev-[decimal]$a.Revenue)*([decimal]$a.NI/[decimal]$a.Revenue)
    [pscustomobject]@{
        Period=$period; Coverage=$coverage; ConsensusRevenue=$rev; ConsensusNI=$ni; ConsensusEPS=$ni/$shares
        ARevenue=$a.Revenue; ANI=$a.NI; AEPS=[decimal]$a.NI/$shares
        WeightedRevenue=$totalRev/$coverage; WeightedNI=$totalNI/$coverage; WeightedEPS=$totalNI/$coverage/$shares
        Gap=$gap; Scale=$scale; BasisPlusMargin=$gap-$scale; ModelAPreBorrow=[decimal]$a.FCFE-[decimal]$a.Borrow
    } | Format-List
}

[decimal]$oldMultiplier=1; [decimal]$newMultiplier=1; [decimal]$unifiedPV=0; [decimal]$originalExplicit=0
foreach ($present in $externalPV) {
    $oldMultiplier*=1+$externalRate
    $newMultiplier*=1+$modelRate
    $externalFlow=[decimal]$present*$oldMultiplier
    $originalExplicit+=[decimal]$present
    $unifiedPV+=$externalFlow/$newMultiplier
}
$externalG=($externalTV*$externalRate-$externalFlow)/($externalTV+$externalFlow)
$sameGrowthTV=$externalFlow*(1+$externalG)/($modelRate-$externalG)
$unifiedTerminalPV=$sameGrowthTV/$newMultiplier
$impliedShares=($originalExplicit+$externalTV/$oldMultiplier)/$publishedOutsideValue
"Simply Wall St replay: implicit shares $impliedShares m; last cash flow $externalFlow m; implied g $externalG"
"Outside-only rate and share normalization: explicit PV $unifiedPV m; terminal PV $unifiedTerminalPV m; per share $(($unifiedPV+$unifiedTerminalPV)/$shares)"

# Final output convention: round each transmitted value to cents, then weight exactly those cents.
$lines=New-Object 'System.Collections.Generic.List[string]'
$lines.Add('[')
for ($i=0; $i -lt $outcome.Count; $i++) {
    $item=$outcome[$i]
    $nameJson=ConvertTo-Json $item.Name -Compress
    $p=[decimal]$item.Probability
    $v=[decimal]::Round([decimal]$item.Final,2)
    $pText=$p.ToString('0.00',[cultureinfo]::InvariantCulture)
    $vText=$v.ToString('0.00',[cultureinfo]::InvariantCulture)
    $line='  {"name": '+$nameJson+', "probability": '+$pText+', "fair_value": '+$vText+'}'
    if ($i -lt $outcome.Count-1) { $line+=',' }
    $lines.Add($line)
}
$lines.Add(']')
$json=$lines -join "`n"
$read=ConvertFrom-Json $json
[decimal]$transmittedWeight=0; [decimal]$transmittedProbability=0
if ($read.Count -ne $outcome.Count) { throw 'Wrong JSON row count' }
for ($i=0; $i -lt $outcome.Count; $i++) {
    $item=$read[$i]
    if (($item.PSObject.Properties.Name -join ',') -ne 'name,probability,fair_value' -or $item.name -ne $outcome[$i].Name) { throw 'Wrong JSON schema or name' }
    $p=[decimal]$item.probability; $v=[decimal]$item.fair_value
    if ($p -ne [decimal]$outcome[$i].Probability -or $v -ne [decimal]::Round([decimal]$outcome[$i].Final,2)) { throw 'JSON and table differ' }
    if ($p -ge [decimal]0.10 -and ($p % [decimal]0.05) -ne 0) { throw 'Wrong probability increment' }
    if ($p -lt [decimal]0.10 -and ($p % [decimal]0.01) -ne 0) { throw 'Wrong small-probability increment' }
    $transmittedProbability+=$p; $transmittedWeight+=$p*$v
}
if ([math]::Abs($transmittedProbability-1) -gt [decimal]0.000000001) { throw 'JSON probabilities do not sum to one' }
"Headline from transmitted values: $([decimal]::Round($transmittedWeight,2))"
$json
