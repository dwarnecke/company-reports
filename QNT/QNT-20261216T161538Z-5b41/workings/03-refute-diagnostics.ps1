$ErrorActionPreference = 'Stop'

# MarketScreener, December 16 snapshot, annual and quarterly projections, USDm.
$fiscal2028Revenue = [decimal]275.7
$fiscal2028Income = [decimal]-613.1
$fy2027Revenue = [decimal]66.89
$fy2027Income = [decimal]-704.5
$q4_2026 = @([decimal]10.58,[decimal]-201.7)
$q1ThroughQ3_2027 = @(([decimal]11.43+[decimal]13.62+[decimal]17.34),([decimal]-170.1-[decimal]171.1-[decimal]167.9))
$q4_2027 = @([decimal]22.87,[decimal]-172.1)
$q1ThroughQ3_2028 = @(([decimal]33.12+[decimal]46.95+[decimal]73),([decimal]-174.8-[decimal]172.1-[decimal]161.8))
$q4_2028 = @(($fiscal2028Revenue-$q1ThroughQ3_2028[0]),($fiscal2028Income-$q1ThroughQ3_2028[1]))
$q4Opening = [decimal]15 / 92
$q4Closing = [decimal]77 / 92
$shares = [decimal]271.713028
$weights = @{ A=[decimal]0.20; B=[decimal]0.25; C=[decimal]0.15; D=[decimal]0.35; E=[decimal]0.05 }
$names = [ordered]@{ A='Platform Leader'; B='Competitive Utility'; C='Rival Displacement'; D='Research Niche'; E='Financial Distress' }

$model = & (Join-Path $PSScriptRoot '03-refute-recompute.ps1') -RunStages -Detailed
$numRows = @($model | Where-Object { $_ -match '^"[A-D]","\d+"' })
$header = $model | Where-Object { $_ -match '^"ID","P"' } | Select-Object -First 1
$rows = @($header) + $numRows | ConvertFrom-Csv
if ($rows.Count -ne 180) { throw "Wrong row count $($rows.Count)" }
$corrected = $rows | Select-Object -Last 60

$consensusP1 = @(($q4_2026[0]*$q4Opening+$q1ThroughQ3_2027[0]+$q4_2027[0]*$q4Closing),($q4_2026[1]*$q4Opening+$q1ThroughQ3_2027[1]+$q4_2027[1]*$q4Closing))
$consensusP2 = @(($q4_2027[0]*$q4Opening+$q1ThroughQ3_2028[0]+$q4_2028[0]*$q4Closing),($q4_2027[1]*$q4Opening+$q1ThroughQ3_2028[1]+$q4_2028[1]*$q4Closing))
Write-Output ('Implied Q4 FY2028 rev={0:F2} NI={1:F2}; FY27 quarter annual differences={2:F2}/{3:F2}' -f $q4_2028[0],$q4_2028[1],($q1ThroughQ3_2027[0]+$q4_2027[0]-$fy2027Revenue),($q1ThroughQ3_2027[1]+$q4_2027[1]-$fy2027Income))
for ($period = 1; $period -le 2; $period++) {
    $series = if ($period -eq 1) { $consensusP1 } else { $consensusP2 }
    Write-Output ('{0} | consensus rebased | {1:F4} | {2:F4} | {3:F4}' -f $period,$series[0],$series[1],($series[1]/$shares))
    $revenue = [decimal]0
    $income = [decimal]0
    foreach ($line in ($corrected | Where-Object { [int]$_.P -eq $period })) {
        $revenue += $weights[$line.ID] * [decimal]$line.Revenue
        $income += $weights[$line.ID] * [decimal]$line.NI
    }
    Write-Output ('{0} | probability-weighted 95% subtotal | {1:F4} | {2:F4} | {3:F4}' -f $period,$revenue,$income,($income/$shares))
    $conditional = [decimal]1 - $weights.E
    Write-Output ('{0} | conditional going-concern weighted | {1:F4} | {2:F4} | {3:F4}' -f $period,($revenue/$conditional),($income/$conditional),($income/$shares/$conditional))
    $niche = $corrected | Where-Object { $_.ID -eq 'D' -and [int]$_.P -eq $period }
    $nicheRevenue = [decimal]$niche.Revenue
    $nicheIncome = [decimal]$niche.NI
    Write-Output ('{0} | research niche | {1:F4} | {2:F4} | {3:F4}' -f $period,$nicheRevenue,$nicheIncome,($nicheIncome/$shares))
    $gap = $series[1] - $nicheIncome
    $scale = ($series[0] - $nicheRevenue)*$nicheIncome/$nicheRevenue
    Write-Output ('{0} | gap {1:F4} | scale {2:F4} | unsplit basis and margin {3:F4}' -f $period,$gap,$scale,($gap-$scale))
}

Write-Output 'Changed explicit operating rows | ID | P | old/new cash tax | old/new NI | old/new owner CF | old/new PV'
for ($rowNo = 0; $rowNo -lt 60; $rowNo++) {
    $before = $rows[$rowNo]
    $after = $rows[$rowNo+120]
    if ([decimal]::Round([decimal]$before.Tax-[decimal]$after.Tax,7) -eq 0) { continue }
    Write-Output ('{0} | {1} | {2:F6}/{3:F6} | {4:F6}/{5:F6} | {6:F6}/{7:F6} | {8:F6}/{9:F6}' -f $after.ID,$after.P,([decimal]$before.Tax),([decimal]$after.Tax),([decimal]$before.NI),([decimal]$after.NI),([decimal]$before.OwnerCF),([decimal]$after.OwnerCF),([decimal]$before.PV),([decimal]$after.PV))
}

$finalValues = [ordered]@{}
foreach ($modelLine in ($model | Where-Object { $_ -match '^2 \| [A-E] \| [-\d.]+ \|' })) {
    $fields = $modelLine -split ' \| '
    $finalValues[$fields[1]] = [decimal]::Round([decimal]$fields[2],2,[MidpointRounding]::AwayFromZero)
}
if ($finalValues.Count -ne 5) { throw 'Missing final outcomes' }
$jsonLines = foreach ($id in $names.Keys) {
    ('  {{"name": "{0}", "probability": {1:F2}, "fair_value": {2:F2}' -f $names[$id],$weights[$id],$finalValues[$id]) + '}'
}
$json = "[" + [Environment]::NewLine + ($jsonLines -join (',' + [Environment]::NewLine)) + [Environment]::NewLine + "]"
$parsed = $json | ConvertFrom-Json
$sum = [decimal]0
$total = [decimal]0
for ($i = 0; $i -lt $parsed.Count; $i++) {
    $item = $parsed[$i]
    if (($item.PSObject.Properties.Name -join ',') -cne 'name,probability,fair_value') { throw 'Invalid outcome JSON schema' }
    $total += [decimal]$item.probability*[decimal]$item.fair_value
    $sum += [decimal]$item.probability
    $id = @($names.Keys)[$i]
    if ($item.name -cne $names[$id] -or [decimal]$item.probability -ne $weights[$id] -or [decimal]$item.fair_value -ne $finalValues[$id]) { throw "JSON differs for $id" }
}
if ($parsed.Count -ne 5 -or $sum -ne 1) { throw 'Invalid probability sum' }
Write-Output ('Printed weighted={0:F4}; probability sum={1:F2}' -f $total,$sum)
foreach ($id in 'A','B','C','D') {
    $caseRows = @($corrected | Where-Object ID -EQ $id)
    $early = $caseRows[4]
    $middle = $caseRows[9]
    $incremental = ([decimal]$middle.Ebit-[decimal]$early.Ebit)/([decimal]$middle.Revenue-[decimal]$early.Revenue)
    Write-Output ('{0} | P5-P10 incremental EBIT per sales dollar={1:P2}' -f $id,$incremental)
}
Write-Output $json
