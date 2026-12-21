$ErrorActionPreference = 'Stop'
if ([decimal]121 / ([decimal]1.10 * [decimal]1.10) -ne 100) { throw 'Decimal check failed.' }

$scheduleFile = Join-Path $PSScriptRoot '03-refute-schedules.txt'
$paths = @('A','B','C','D','E')
$stages = @{}
$weighted = @{}
$names = @('Embedded Compounding','Global Cross-Sell','Portable Checkout','Refund Unbundling','Creditor Restructuring')
[decimal[]]$weights = @(0.50,0.20,0.15,0.10,0.05)
[decimal]$shareCount = [decimal]74.943944 + [decimal]2.897424 + [decimal]10.253296 * [decimal]1.1002

# MarketScreener US annual and quarterly tables, retrieved December 19, 2026.
[decimal[]]$fiscalRevenue = @(5031,5486,6028)
[decimal[]]$fiscalEarnings = @(106.7,164.7,206.1)
[decimal[]]$quarterRevenue = @(1296,1434,(6028-1347-1528-1577))
[decimal[]]$quarterEarnings = @(29.91,55.74,([decimal]206.1-[decimal]14.8-[decimal]43.63-[decimal]71.47))
[decimal]$stubWidth = [decimal]12 / 92

$lines = Get-Content -LiteralPath $scheduleFile
foreach ($stage in 0..4) {
    $stages[$stage] = [ordered]@{}
    $weighted[$stage] = [decimal]0
    for ($i=0; $i -lt $paths.Count; $i++) {
        $key = $paths[$i]
        $line = $lines | Where-Object { $_ -match "^Stage $stage $key \| raw" }
        if ($line -notmatch 'floor ([0-9.]+)$') { throw "Missing $stage $key" }
        $stages[$stage][$key] = [decimal]::Round([decimal]$Matches[1], 2)
        $weighted[$stage] += $stages[$stage][$key] * $weights[$i]
    }
    'Stage {0} printed weighted {1:F4} effect {2:F4}' -f $stage,$weighted[$stage],($weighted[$stage]-$weighted[[math]::Max(0,$stage-1)])
}

$final = ($lines | Select-String '^Stage 4 A \|' | Select-Object -First 1).LineNumber - 1
$head = 'ID,P,Gross,Net,Ebit,Da,Capex,Fade,Income,OtherWC,Capital,Debt,Equity,Borrow,Owner,Invest,Interest'
$rows = $lines[$final..($lines.Count-1)] | Where-Object { $_ -match '^[ABCD],' } | ConvertFrom-Csv -Header ($head.Split(','))
foreach ($i in 0..1) {
    $period = $i + 1
    $selected = $rows | Where-Object P -eq $period
    [decimal]$sumIncome = 0
    [decimal]$sumRevenue = 0
    foreach ($j in 0..3) {
        $scenario = $selected | Where-Object ID -eq $paths[$j]
        $sumIncome += $weights[$j] * [decimal]$scenario.Income
        $sumRevenue += $weights[$j] * [decimal]$scenario.Gross
    }
    $base = $selected | Where-Object ID -eq 'A'
    [decimal]$rev = $fiscalRevenue[$period] + $stubWidth * ($quarterRevenue[$i] - $quarterRevenue[$period])
    [decimal]$ni = $fiscalEarnings[$period] + $stubWidth * ($quarterEarnings[$i] - $quarterEarnings[$period])
    [decimal]$difference = $ni - [decimal]$base.Income
    [decimal]$scale = ($rev - [decimal]$base.Gross) * [decimal]$base.Income / [decimal]$base.Gross
    'P{0} | provider {1:F3}/{2:F3}/{3:F4} | A {4:F3}/{5:F3}/{6:F4} | 95% contribution {7:F3}/{8:F3}/{9:F4} | weighted conditional {10:F3}/{11:F3}/{12:F4} | total/scale/combined residual {13:F3}/{14:F3}/{15:F3}' -f $period,$rev,$ni,($ni/$shareCount),([decimal]$base.Gross),([decimal]$base.Income),([decimal]$base.Income/$shareCount),$sumRevenue,$sumIncome,($sumIncome/$shareCount),($sumRevenue/[decimal]0.95),($sumIncome/[decimal]0.95),($sumIncome/$shareCount/[decimal]0.95),$difference,$scale,($difference-$scale)
}

$jsonLines = foreach ($i in 0..4) {
    $invariant = [System.Globalization.CultureInfo]::InvariantCulture
    $pText = $weights[$i].ToString('F2', $invariant)
    $vText = $stages[4][$paths[$i]].ToString('F2', $invariant)
    '  {' + ('"name": "{0}", "probability": {1}, "fair_value": {2}' -f $names[$i],$pText,$vText) + '}'
}
$json = "[`n" + ($jsonLines -join ",`n") + "`n]"
$objects = ConvertFrom-Json -InputObject $json
[decimal]$totalProbability = 0
[decimal]$reweighted = 0
if ($objects.Count -ne $paths.Count) { throw 'Wrong JSON row count.' }
for ($i=0; $i -lt $objects.Count; $i++) {
    $obj = $objects[$i]
    if (($obj.PSObject.Properties.Name -join ',') -cne 'name,probability,fair_value') { throw 'Wrong JSON schema.' }
    [decimal]$p = $obj.probability
    [decimal]$v = $obj.fair_value
    if ($obj.name -cne $names[$i] -or $p -ne $weights[$i] -or $v -ne $stages[4][$paths[$i]]) { throw 'JSON does not match outcomes.' }
    if ($p -ge [decimal]0.10 -and $p % [decimal]0.05 -ne 0) { throw 'Invalid probability increment.' }
    $totalProbability += $p
    $reweighted += $p*$v
}
if ($totalProbability -ne 1 -or $reweighted -ne $weighted[4]) { throw 'Weighted value or probability mismatch.' }
'Final probability {0:F9} weighted {1:F2}' -f $totalProbability,$reweighted
$json
