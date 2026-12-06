$ErrorActionPreference = 'Stop'

# USD millions. MarketScreener, December 4, Projected Income Statement, quarterly and annual.
# Archived figures in order Q2 FY27, Q3 FY27, Q4 FY27, Q1 FY28, Q2 FY28, Q3 FY28, Q4 FY28, Q1 FY29.
$qRevenue = [decimal[]]@(3546,3619,3957,3930,4054,4133,4527,4478)
$qNI = [decimal[]]@(247,224.4,348.3,428.3,468,434.7,583.8,548.5)
$qPretax = [decimal[]]@(231.2,250.2,399.6,339.9,347.7,364.6,549.2,491.3)
$fy28Revenue = [decimal]16764
$fy29Revenue = [decimal]19239
$fy28NI = [decimal]1780
$fy29NI = [decimal]2641
$stub = [decimal]34 / [decimal]92
$shares = [decimal]838
# Published face amounts and equivalent denominator-only comparisons.
$oldAnalystShares = [decimal]823
$tonShares = [decimal]858.8

function Rebase-Quarters([decimal]$InitialQ2, [decimal]$InitialQ3, [decimal]$InitialQ4, [decimal]$NextQ1, [decimal]$NextQ2) {
    (1-$stub)*$InitialQ2 + $InitialQ3 + $InitialQ4 + $NextQ1 + $stub*$NextQ2
}
if ((Rebase-Quarters 100 100 100 100 100) -ne [decimal]400) { throw 'Calendar check failed.' }
$source = Get-Content -Raw -LiteralPath (Join-Path $PSScriptRoot '03-refute-recomputed-schedules.json') | ConvertFrom-Json
$resultA = $source | Where-Object Id -eq A

$p1Revenue = Rebase-Quarters $qRevenue[0] $qRevenue[1] $qRevenue[2] $qRevenue[3] $qRevenue[4]
$p1NI = Rebase-Quarters $qNI[0] $qNI[1] $qNI[2] $qNI[3] $qNI[4]
$p1Pretax = Rebase-Quarters $qPretax[0] $qPretax[1] $qPretax[2] $qPretax[3] $qPretax[4]
$p1ImpliedTax = $p1Pretax-$p1NI
$p2StubSales = $qRevenue[4]*$fy29Revenue/$fy28Revenue
$p2StubNI = $qNI[4]*$fy29NI/$fy28NI
$p2Revenue = Rebase-Quarters $qRevenue[4] $qRevenue[5] $qRevenue[6] $qRevenue[7] $p2StubSales
$p2NI = Rebase-Quarters $qNI[4] $qNI[5] $qNI[6] $qNI[7] $p2StubNI

for ($y=0; $y -lt 2; $y++) {
    $year = $y + 1
    $quarterlyRevenue = @($p1Revenue,$p2Revenue)[$y]
    $quarterlyNI = @($p1NI,$p2NI)[$y]
    $forecast = $resultA.Years[$y]
    $scale = ($quarterlyRevenue-[decimal]$forecast.Sales)*([decimal]$forecast.NI/[decimal]$forecast.Sales)
    $gap = $quarterlyNI-[decimal]$forecast.NI
    Write-Output ('P{0}: revenue {1:F6}, NI {2:F6}, EPS {3:F6}; gap {4:F6}, scale {5:F6}, combined remaining {6:F6}' -f
        $year,$quarterlyRevenue,$quarterlyNI,($quarterlyNI/$shares),$gap,$scale,($gap-$scale))
}
Write-Output ('P1 aggregator EBT {0:F6}, imputed published-row tax {1:F6}, difference versus A tax {2:F6}' -f
    $p1Pretax,$p1ImpliedTax,([decimal]$resultA.Years[0].Tax-$p1ImpliedTax))
Write-Output ('P2 imputed stub-quarter revenue {0:F6}, NI {1:F6}' -f $p2StubSales,$p2StubNI)
Write-Output ('Denominator-only TON {0:F4}; MCH exit and Gordon {1:F4} {2:F4}' -f
    ([decimal]124.97*$tonShares/$shares),([decimal]94.04*$oldAnalystShares/$shares),([decimal]73.98*$oldAnalystShares/$shares))
