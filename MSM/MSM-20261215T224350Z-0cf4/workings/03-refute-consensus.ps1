$ErrorActionPreference = 'Stop'

# USD millions. MarketScreener US Financials, annual and quarterly tables,
# and fiscal calendar EPS table. Retrieved December 15, 2026.
$fiscal = @{
    Sales = @(4351d,4605d,4797d)
    NI = @(312.4d,363.8d,391.6d)
    EPS = @(5.591d,6.534d,7.101d)
}
$q1 = @{ Sales=@(1063d,1115d); NI=@(70.87d,81.60d); EPS=@(1.26d,1.46d) }
$q2 = @{ Sales=@(1019d,1085d); NI=@(62.70d,75.28d); EPS=@(1.11d,1.34d) }
$q2Elapsed = @(12d,13d,10d)
$q2Total = @(62d,63d,63d)
$FY28AnnualDays = 257d
$FY29AnnualDays = 252d
$sourceShares = 55.858d
$shares = 56.072366d
$probabilities = @{A=.55d; B=.25d; C=.15d; D=.05d}

$schedules = Import-Csv (Join-Path $PSScriptRoot '03-refute-schedules.csv')
$observations = [collections.generic.list[object]]::new()
$gaps = [collections.generic.list[object]]::new()
foreach ($i in 0..1) {
    $n = $i + 1
    $rebased = @{}
    foreach ($line in @('Sales','NI','EPS')) {
        $gone = $q1[$line][$i] + $q2[$line][$i] * $q2Elapsed[$i] / $q2Total[$i]
        if ($i -eq 0) {
            $added = $q1[$line][1] + $q2[$line][1] * $q2Elapsed[1] / $q2Total[1]
        } else {
            $sameSeason = $q1[$line][1] + $q2[$line][1] * $q2Elapsed[2] / $q2Total[2]
            $dayGrowth = ($fiscal[$line][2] / $FY29AnnualDays) / ($fiscal[$line][1] / $FY28AnnualDays)
            $added = $sameSeason * $dayGrowth
        }
        $rebased[$line] = $fiscal[$line][$i] - $gone + $added
    }
    $epsShareEffect = $rebased.EPS * ($sourceShares / $shares - 1d)
    $observations.Add([pscustomobject]@{Period=$n; Series='Consensus'; Revenue=$rebased.Sales; NetIncome=$rebased.NI; EPS=$rebased.EPS+$epsShareEffect})
    $year = $schedules | Where-Object { [int]$_.Period -eq $n }
    $a = $year | Where-Object ID -eq A
    [decimal]$weightedNI=0; [decimal]$weightedSales=0
    foreach ($row in $year) {
        $p = $probabilities[$row.ID]
        # D has no P1/P2 operating forecast. For consensus diagnostics only, use
        # the C operating proxy, which also supplies D's P3 operating asset base.
        if ($row.ID -eq 'C') { $p += $probabilities.D }
        $weightedSales += $p * [decimal]$row.Sales
        $weightedNI += $p * [decimal]$row.NI
    }
    $observations.Add([pscustomobject]@{Period=$n; Series='Weighted model with D proxy'; Revenue=$weightedSales; NetIncome=$weightedNI; EPS=$weightedNI/$shares})
    $observations.Add([pscustomobject]@{Period=$n; Series='A Embedded Incumbent'; Revenue=[decimal]$a.Sales; NetIncome=[decimal]$a.NI; EPS=[decimal]$a.NI/$shares})
    $gap = $rebased.NI - [decimal]$a.NI
    $scale = ($rebased.Sales - [decimal]$a.Sales) * ([decimal]$a.NI / [decimal]$a.Sales)
    $gaps.Add([pscustomobject]@{Period=$n; NIGap=$gap; Scale=$scale; BasisPlusMargin=$gap-$scale; VendorEPSShareEffect=$epsShareEffect; EPSFromNI=$rebased.NI/$shares})
}
$observations | Export-Csv -NoTypeInformation (Join-Path $PSScriptRoot '03-refute-consensus.csv')
$gaps | Export-Csv -NoTypeInformation (Join-Path $PSScriptRoot '03-refute-gaps.csv')
$observations | Format-Table
$gaps | Format-Table
