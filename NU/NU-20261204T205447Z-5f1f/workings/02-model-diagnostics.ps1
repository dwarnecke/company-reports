$ErrorActionPreference='Stop'
. (Join-Path $PSScriptRoot '02-model-dcf.ps1') -InitOnly

$q = Get-Quarter $Inputs
$reported9mRevenue = [decimal]16.301539
$quarterlyRunRate = [decimal]5.820364
$actualOpex = [decimal]1.078264
$actualManagerOpex = [decimal]0.846
$adjustmentToEffRevenue = [decimal]4.386-([decimal]5.820364-[decimal]1.571596-[decimal]0.143383)
$syntheticOpex = $q.Quarter.Service+$q.Quarter.Marketing+$q.Quarter.CashOverhead+$q.Quarter.SBC+$q.Quarter.DA
$effExpense = $syntheticOpex*$actualManagerOpex/$actualOpex
$effDenom = $q.Quarter.Revenue-$q.Quarter.DepositCost-$q.Quarter.OtherFunding-$q.Quarter.Interest-$q.Quarter.Txn+$adjustmentToEffRevenue
'FY26 revenue {0:F3}; FY26 managerial efficiency proxy {1:P2}; Q4 efficiency proxy {2:P2}; Q4 managerial expense proxy {3:F3}' -f ($reported9mRevenue+$q.Quarter.Revenue),(([decimal]2.300+$effExpense)/([decimal]12.190+$effDenom)),($effExpense/$effDenom),$effExpense
$cashTaxes = @(
    @{Period='FY23'; Pbt=1.539078; Tax=0.508548; Cash=0.612447}
    @{Period='FY24'; Pbt=2.795198; Tax=0.823086; Cash=1.262541}
    @{Period='FY25'; Pbt=3.868419; Tax=0.996747; Cash=1.641663}
    @{Period='9M26'; Pbt=3.540912; Tax=0.516834; Cash=2.057201}
)
foreach ($qtr in $cashTaxes) {
    '{0}: book ETR {1:P2}; cash paid / pretax {2:P2}' -f $qtr.Period,([decimal]$qtr.Tax/[decimal]$qtr.Pbt),([decimal]$qtr.Cash/[decimal]$qtr.Pbt)
}
$provisional = Clone-Inputs $Inputs
$provisional.EndTaxShift = [decimal]0
$research5 = @{R=33.5; B=30.8; C=24.5; G=35.0}
$research10 = @{R=49.5; B=40.1; C=26.5; G=58.6}
$beforeLaw = [decimal]0
foreach ($id in $Scenarios.Keys) {
    $SkipCycle = $false
    $actual = Get-Forecast $id $Inputs
    $oldLaw = Get-Forecast $id $provisional
    $beforeLaw += $oldLaw.PerShare*$oldLaw.Probability
    $SkipCycle = $true
    $unstressed = Get-Forecast $id $Inputs
    $SkipCycle = $false
    $p1 = $actual.Series[0]
    $p2 = $actual.Series[1]
    $fte = ($p1.Revenue-$q.Quarter.Revenue*$Rest)/$P1Fraction
    $size5 = $actual.Series[4].Revenue
    $size10 = $actual.Series[9].Revenue
    '{0} full-year equivalent FY27 revenue {1:F2}, P1 vs Q3 annualized {2:P2}, P2 NI unshocked {3:F2}, change {4:P1}, value at prior ETR {5:F4}, P5/P10 vs research {6:P1}/{7:P1}' -f $id,$fte,($p1.Revenue/($quarterlyRunRate*[decimal]4)-[decimal]1),$unstressed.Series[1].NI,($p2.NI/$unstressed.Series[1].NI-[decimal]1),$oldLaw.PerShare,($size5/[decimal]$research5[$id]-[decimal]1),($size10/[decimal]$research10[$id]-[decimal]1)
}
'Weighted value before statutory tax update (same operating paths) {0:F6}' -f $beforeLaw
