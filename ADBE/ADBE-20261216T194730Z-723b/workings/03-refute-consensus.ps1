[CmdletBinding()]
param()
Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'
[decimal]$shares = 0.385
[decimal[]]$annualRevenue = @(28.033,29.433)
[decimal[]]$annualNI = @(7.934,8.428)
[decimal[]]$quarterRevenue = @(7.323,7.179)
[decimal[]]$quarterNI = @(2.188,2.066)
[int[]]$oldDays = @(19,13)
[int[]]$newDays = @(13,15)
[int[]]$oldQuarterDays = @(98,91)
[decimal]$extraWeek = 0.520
[decimal]$penmarkEquity = 107.847
$ids = @('A','B','C')
$cases = Import-Csv -LiteralPath (Join-Path $PSScriptRoot '03-refute-final-valuation.csv')
[decimal]$probabilitySum = 0
[decimal]$weightedPrinted = 0
foreach ($c in $cases) {
    [decimal]$p = $c.Probability
    if ($p -ge [decimal]0.1 -and $p % [decimal]0.05 -ne 0) { throw 'Probability step failed.' }
    if ($p -lt [decimal]0.1 -and $p % [decimal]0.01 -ne 0) { throw 'Probability step failed.' }
    $probabilitySum += $p
    $weightedPrinted += $p * [math]::Round([decimal]$c.Value,2)
}
if ([math]::Abs($probabilitySum - 1) -gt [decimal]0.000000001 -or $cases.Count -ne 3) { throw 'Outcome table does not reconcile.' }
[decimal]$clean27QuarterNI = $quarterNI[0] * ($quarterRevenue[0] - $extraWeek) / $quarterRevenue[0]
[decimal]$clean27AnnualNI = $annualNI[0] - ($quarterNI[0] - $clean27QuarterNI)
$quarterRevenue += $quarterRevenue[1] * $annualRevenue[1] / ($annualRevenue[0] - $extraWeek)
$quarterNI += $quarterNI[1] * $annualNI[1] / $clean27AnnualNI
$consensus = @(for ($i=0; $i -lt 2; $i++) {
    [decimal]$rev = $annualRevenue[$i] - $quarterRevenue[$i] * $oldDays[$i] / $oldQuarterDays[$i] + $quarterRevenue[$i+1] * $newDays[$i] / 91
    [decimal]$ni = $annualNI[$i] - $quarterNI[$i] * $oldDays[$i] / $oldQuarterDays[$i] + $quarterNI[$i+1] * $newDays[$i] / 91
    [decimal]$weightedRev = 0
    [decimal]$weightedNI = 0
    [decimal]$revA = 0
    [decimal]$niA = 0
    foreach ($id in $ids) {
        $rows = Import-Csv -LiteralPath (Join-Path $PSScriptRoot "03-refute-final-$id.csv")
        $p = [decimal]($cases | Where-Object ID -eq $id).Probability
        $weightedRev += $p * [decimal]$rows[$i].Sales
        $weightedNI += $p * [decimal]$rows[$i].NI
        if ($id -eq 'A') {
            $revA = $rows[$i].Sales
            $niA = $rows[$i].NI
        }
    }
    [decimal]$scale = ($rev - $revA) * ($niA / $revA)
    [decimal]$gap = $ni - $niA
    [pscustomobject]@{P=($i+1); ConsensusRev=$rev; ConsensusNI=$ni; ConsensusEPS=($ni/$shares); WeightedRev=$weightedRev; WeightedNI=$weightedNI; WeightedEPS=($weightedNI/$shares); ARev=$revA; ANI=$niA; AEPS=($niA/$shares); Gap=$gap; Scale=$scale; BasisAndMargin=($gap-$scale)}
})
$consensus | Export-Csv -LiteralPath (Join-Path $PSScriptRoot '03-refute-consensus.csv') -NoTypeInformation -Encoding UTF8
$consensus | Format-List
"FY29 Q1 proxy revenue $($quarterRevenue[2]), earnings $($quarterNI[2])"
"Penmark denominator-only conversion = $($penmarkEquity/$shares)"
"Weighted from printed values = $weightedPrinted, to cent = $([math]::Round($weightedPrinted,2))"
$json = '[' + [Environment]::NewLine
for ($i=0; $i -lt $cases.Count; $i++) {
    $c = $cases[$i]
    $n = ConvertTo-Json -InputObject $c.Name -Compress
    $pv = ([decimal]$c.Value).ToString('F2',[Globalization.CultureInfo]::InvariantCulture)
    $pp = ([decimal]$c.Probability).ToString('F2',[Globalization.CultureInfo]::InvariantCulture)
    $json += ('  {{"name": {0}, "probability": {1}, "fair_value": {2}}}' -f $n,$pp,$pv)
    if ($i+1 -lt $cases.Count) { $json += ',' }
    $json += [Environment]::NewLine
}
$json += ']'
$parsed = ConvertFrom-Json -InputObject $json
if ($parsed.Count -ne $cases.Count) { throw 'JSON array length mismatch.' }
for ($i=0; $i -lt $parsed.Count; $i++) {
    if (($parsed[$i].PSObject.Properties.Name -join ',') -cne 'name,probability,fair_value') { throw 'JSON fields failed.' }
    if ($parsed[$i].name -cne $cases[$i].Name -or [decimal]$parsed[$i].probability -ne [decimal]$cases[$i].Probability -or [decimal]$parsed[$i].fair_value -ne [math]::Round([decimal]$cases[$i].Value,2)) { throw 'JSON table mismatch.' }
}
$json | Set-Content -LiteralPath (Join-Path $PSScriptRoot '03-refute-outcomes.json') -Encoding UTF8
$json

