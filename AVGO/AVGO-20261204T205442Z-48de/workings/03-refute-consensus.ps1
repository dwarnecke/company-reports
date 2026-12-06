param([switch]$WriteFiles)
$ErrorActionPreference = 'Stop'

# Dated public estimates, USD billions and dollars per share.
[decimal[]]$tenetRev = @(173.9,279.3,356.4)
[decimal[]]$tenetNet = @(95.0,148.2,196.5)
[decimal[]]$tenetEps = @(19.30,30.38,40.48)
[decimal[]]$marketAnnual = @(174.358,78.809)
[decimal[]]$marketQ127 = @(36.945,16.338)
[decimal[]]$marketQ128 = @(57.890,28.521)
$valuationDate = [datetime]'2026-12-04'
$fyEnds = @('2026-11-01','2027-10-31','2028-10-29','2029-10-28') | ForEach-Object { [datetime]$_ }
$quarterDays = 91
[decimal[]]$sbc = @(8.2,8.817312020879120879120879121)
[decimal[]]$ppa = @(6.88,5.73)
[decimal[]]$restructure = @(0.30,0.30)
[decimal[]]$modelTax = @(0.155,0.165)
$check = [decimal]1.10 * [decimal]1.10
if ([decimal]121 / $check -ne 100) { throw 'Decimal check failed' }

$header = Get-Content -Raw -LiteralPath (Join-Path $PSScriptRoot '03-refute-constants.json') | ConvertFrom-Json
$all = Import-Csv -LiteralPath (Join-Path $PSScriptRoot '03-refute-valuations.csv')
$a = $all | Where-Object ID -EQ 'A'
[decimal]$shares = 4.894629865
if ([math]::Abs([decimal]$header.Shares - $shares) -gt [decimal]0.000000000001) { throw 'Share basis failed' }
[decimal]$survival = 0
[decimal[]]$survivalRev = @(0,0)
[decimal[]]$survivalNet = @(0,0)
foreach ($row in $all) {
    if ($row.ID -eq 'F') { continue }
    [decimal]$p = $row.Probability
    $survival += $p
    $survivalRev[0] += $p * [decimal]$row.P1Revenue
    $survivalRev[1] += $p * [decimal]$row.P2Revenue
    $survivalNet[0] += $p * [decimal]$row.P1NI
    $survivalNet[1] += $p * [decimal]$row.P2NI
}
[decimal[]]$primaryRevenue = @($a.P1Revenue,$a.P2Revenue)
[decimal[]]$primaryNet = @($a.P1NI,$a.P2NI)

function New-Comparison([int]$Period,[string]$Series,[decimal]$Revenue,[decimal]$Net) {
    [pscustomobject]@{Period=$Period; Series=$Series; Revenue=$Revenue; NetIncome=$Net; EPS=$Net/$shares}
}
$results = foreach ($j in 0..1) {
    $period = $j+1
    $priorStub = ($valuationDate.AddYears($j) - $fyEnds[$j]).Days
    $nextStub = ($valuationDate.AddYears($j+1) - $fyEnds[$j+1]).Days
    $fiscalDays = ($fyEnds[$j+1]-$fyEnds[$j]).Days
    $nextFiscalDays = ($fyEnds[$j+2]-$fyEnds[$j+1]).Days
    [decimal]$annualCut = [decimal]$priorStub / $fiscalDays
    [decimal]$annualAdd = [decimal]$nextStub / $nextFiscalDays
    [decimal]$revenue = $tenetRev[$j]*(1-$annualCut) + $tenetRev[$j+1]*$annualAdd
    [decimal]$net = $tenetNet[$j]*(1-$annualCut) + $tenetNet[$j+1]*$annualAdd
    [decimal]$gap = $net - $primaryNet[$j]
    [decimal]$scale = ($revenue-$primaryRevenue[$j]) * $primaryNet[$j] / $primaryRevenue[$j]
    [decimal]$taxFactor = 1-$modelTax[$j]
    [decimal]$basisSbc = $sbc[$j]*$taxFactor
    [decimal]$basisPpa = $ppa[$j]*$taxFactor
    [decimal]$basisRestruct = $restructure[$j]*$taxFactor
    [decimal]$basisProxy = $basisSbc+$basisPpa+$basisRestruct
    $rebased = New-Comparison $period 'Tenet Street basis' $revenue $net
    $rebased | Add-Member NoteProperty Gap $gap
    $rebased | Add-Member NoteProperty Scale $scale
    $rebased | Add-Member NoteProperty BasisSbc $basisSbc
    $rebased | Add-Member NoteProperty BasisAmort $basisPpa
    $rebased | Add-Member NoteProperty BasisRestruct $basisRestruct
    $rebased | Add-Member NoteProperty BasisProxy $basisProxy
    $rebased | Add-Member NoteProperty ResidualWithProxy ($gap-$scale-$basisProxy)
    $rebased
    if ($j -eq 0) {
        [decimal]$qCut = [decimal]$priorStub / $quarterDays
        [decimal]$qAdd = [decimal]$nextStub / $quarterDays
        $mrev = $marketAnnual[0]-$marketQ127[0]*$qCut+$marketQ128[0]*$qAdd
        $mnet = $marketAnnual[1]-$marketQ127[1]*$qCut+$marketQ128[1]*$qAdd
        $mr = New-Comparison $period 'MarketScreener apparent reported basis' $mrev $mnet
        $mr | Add-Member NoteProperty Gap ($mnet-$primaryNet[$j])
        $mr | Add-Member NoteProperty Scale (($mrev-$primaryRevenue[$j]) * $primaryNet[$j] / $primaryRevenue[$j])
        $mr
    }
    New-Comparison $period 'Model A' $primaryRevenue[$j] $primaryNet[$j]
    New-Comparison $period 'Model conditional on going concern' ($survivalRev[$j]/$survival) ($survivalNet[$j]/$survival)
}
$results | ConvertTo-Json -Depth 3
if ($WriteFiles) {
    $results | ConvertTo-Json -Depth 3 | Set-Content -Encoding UTF8 (Join-Path $PSScriptRoot '03-refute-consensus.json')
}
