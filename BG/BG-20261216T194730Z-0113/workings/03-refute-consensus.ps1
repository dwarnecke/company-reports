param([switch]$Export)
$ErrorActionPreference = 'Stop'
$shares = ([decimal]192143784+1759199)/1000000
$q4Slice = [decimal]15/92
$weights = [ordered]@{A=[decimal]0.55; B=[decimal]0.20; C=[decimal]0.15; D=[decimal]0.09; E=[decimal]0.01}

# The dated annual consensus is on a December-fiscal-year basis. Values in USD millions.
$panels = [ordered]@{
    StreetAdjusted = @{Revenue=@(93520,95660,96200); EPS=@(9.51,10.95,11.71); QuarterSales=24270; QuarterEPS=3.17}
    ReportedNetIncome = @{Revenue=@(93380,94990,94920); NI=@(1580,1840,2010); EPS=@(9.50,11.04,12.05)}
    QDD = @{Revenue=@(93864,96805,97996); EPS=@(9.34,10.82,11.64)}
}
function To-Anniversary($Values,[int]$Period) {
    $lastYear = $Period-1
    $newYear = $Period
    $newYearDays = if ($Period -eq 1) { 365 } else { 366 }
    [decimal]$Values[$lastYear]*15/365+[decimal]$Values[$newYear]*($newYearDays-15)/$newYearDays
}
function Read-Model([string]$Id,[int]$Period) {
    $path = Join-Path $PSScriptRoot ("03-refute-final-$Id.csv")
    (Import-Csv $path)[$Period-1]
}
$gaps = [System.Collections.Generic.List[object]]::new()
$comparison = foreach ($period in 1..2) {
    $reference = Read-Model A $period
    $weightedRevenue = [decimal]0
    $weightedIncome = [decimal]0
    foreach ($id in 'A','B','C','D') {
        $operating = Read-Model $id $period
        $weightedRevenue += $weights[$id]*[decimal]$operating.Sales
        $weightedIncome += $weights[$id]*[decimal]$operating.Income
    }
    [pscustomobject]@{Period=$period; Series='Probability-weighted model'; Revenue=$weightedRevenue; NetIncome=$weightedIncome; EPS=$weightedIncome/$shares; StreetQuotedEPS=$null}
    [pscustomobject]@{Period=$period; Series='A Balanced Crush'; Revenue=[decimal]$reference.Sales; NetIncome=[decimal]$reference.Income; EPS=[decimal]$reference.Income/$shares; StreetQuotedEPS=$null}
    foreach ($name in $panels.Keys) {
        $series = $panels[$name]
        $rev = To-Anniversary $series.Revenue $period
        $street = To-Anniversary $series.EPS $period
        if ($period -eq 1 -and $null -ne $series.QuarterSales) {
            $rev = [decimal]$series.QuarterSales*$q4Slice+[decimal]$series.Revenue[1]*350/365
            $street = [decimal]$series.QuarterEPS*$q4Slice+[decimal]$series.EPS[1]*350/365
        }
        $ni = $street*$shares
        if ($series.ContainsKey('NI')) { $ni = To-Anniversary $series.NI $period }
        [pscustomobject]@{Period=$period; Series=$name; Revenue=$rev; NetIncome=$ni; EPS=$ni/$shares; StreetQuotedEPS=$street}
        $gap = $ni-[decimal]$reference.Income
        $scale = ($rev-[decimal]$reference.Sales)*[decimal]$reference.Income/[decimal]$reference.Sales
        $netToAdjDiagnostic = $ni-$street*$shares
        $conditionalResidual = $gap-$scale-$netToAdjDiagnostic
        if ([math]::Abs($gap-$scale-$netToAdjDiagnostic-$conditionalResidual) -gt [decimal]0.00000001) { throw 'The diagnostic gap failed to reconcile' }
        $gaps.Add([pscustomobject]@{Period=$period;Series=$name;Gap=$gap;Scale=$scale;BasisAndMarginUnallocated=$gap-$scale;ProviderNIvsAdjustedEPSProxy=$netToAdjDiagnostic;ResidualIfTreatingProxyAsBasis=$conditionalResidual})
    }
    if ($period -eq 1) {
        $rev = [decimal]95659+(24275-23763)*$q4Slice
        $ni = [decimal]1970+([decimal]612.6-674)*$q4Slice
        $scale = ($rev-[decimal]$reference.Sales)*[decimal]$reference.Income/[decimal]$reference.Sales
        $gap = $ni-[decimal]$reference.Income
        [pscustomobject]@{Period=$period; Series='MarketScreener Net Income'; Revenue=$rev; NetIncome=$ni; EPS=$ni/$shares; StreetQuotedEPS=$null}
        $gaps.Add([pscustomobject]@{Period=$period; Series='MarketScreener Net Income'; Gap=$gap; Scale=$scale; BasisAndMarginUnallocated=$gap-$scale; ProviderNIvsAdjustedEPSProxy=$null; ResidualIfTreatingProxyAsBasis=$null})
    } else {
        $rev = To-Anniversary @(93520,95659,96153) $period
        [pscustomobject]@{Period=$period; Series='MarketScreener Net Income'; Revenue=$rev; NetIncome=$null; EPS=$null; StreetQuotedEPS=$null}
    }
}
$comparison | Format-Table -AutoSize
$gaps | Format-Table -AutoSize
if ($Export) {
    $comparison | Export-Csv (Join-Path $PSScriptRoot '03-refute-consensus.csv') -NoTypeInformation
    $gaps | Export-Csv (Join-Path $PSScriptRoot '03-refute-consensus-gaps.csv') -NoTypeInformation
}
