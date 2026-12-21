param()
$ErrorActionPreference = 'Stop'
. (Join-Path $PSScriptRoot '02-model-inputs.ps1')

function SumEscalation([decimal]$Escalator,[int]$Years) {
    [decimal]$current = 1
    [decimal]$total = 0
    for ($index=0; $index -lt $Years; $index++) {
        $total += $current
        $current *= (1 + $Escalator)
    }
    return $total
}

if ((SumEscalation .10d 3) -ne 3.31d) { throw 'Geometric sum check failed.' }
$recoverySeniorAndCosts = 8.65d + .53d
$recoveryOtherProceeds = 1.95d + .34d + .60d + $Excess
$recoveryPreference = $MacPaidIn*$MacFloor + $OpenE1 + $NovemberSeriesGUnits/1000000d
$recoveryBreakEvenYield = .73d / ($recoverySeniorAndCosts + $recoveryPreference - $recoveryOtherProceeds)
$referenceP5 = @{ A=4.15d; B=5.65d; C=3.55d; D=3.15d; F=3.50d }
$referenceP10 = @{ A=5.40d; B=9.55d; C=3.75d; D=3.95d; F=4.85d }

Write-Output "Peer sample first-year million dollars/IT MW. River Bend=$(7000d/245d/(SumEscalation .03d 15)); Beacon Point=$(9800d/352d/(SumEscalation .03d 15)); November APLD 2%=$(5400d/150d/(SumEscalation .02d 18)); November APLD 3%=$(5400d/150d/(SumEscalation .03d 18))"
Write-Output "Restructuring P3 cash proceeds break-even cap yield=$recoveryBreakEvenYield; contractual F redemption cash before interest=$NewNoteFailurePrincipalCash; remaining Series G common approximation=$SeriesGCommon"
foreach ($id in 'A','B','C','D','F') {
    $rows = @(Import-Csv -LiteralPath (Join-Path $PSScriptRoot ("02-model-schedule-" + $id + ".csv")))
    if ($rows.Count -ne 10) { throw "Period count invalid for $id" }
    foreach ($row in $rows) {
        if ([math]::Abs([decimal]$row.BSCheck) -gt .000000001d) { throw "Balance check failed for $id" }
    }
    $p5=$rows[4]; $p10=$rows[9]
    $growth5 = [decimal]$p5.NormRevenue/$referenceP5[$id]-1
    $growth10 = [decimal]$p10.NormRevenue/$referenceP10[$id]-1
    $p10Invest = [decimal]$p10.NetInvest
    $p10Coverage = [decimal]$p10.InterestCoverage
    $p10DA = [decimal]$p10.DA/[decimal]$p10.Sales
    $p10Capex = [decimal]$p10.Capex/[decimal]$p10.Sales
    Write-Output "${id}: relative size differences at P5 and P10 $growth5 $growth10; last net investment $p10Invest and EBIT/interest $p10Coverage; last Capex/Sales $p10Capex and DA/Sales $p10DA"
}
