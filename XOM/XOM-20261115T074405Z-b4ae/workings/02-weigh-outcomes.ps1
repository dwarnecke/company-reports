$ErrorActionPreference = 'Stop'

# ExxonMobil weigh-stage calculations. Monetary amounts are USD billions.
# The outcome probabilities and owner-cash margins are judgments explained in the stage document.

$ttmRevenue = [decimal]396.627
$ttmOwnerCash = [decimal]31.832
$ttmOwnerCashExIdentified = [decimal]35.483

# ExxonMobil's 2030 plan starts with $47bn of normalized 2024 CFO excluding
# identified items and working-capital/other, and adds $35bn by 2030.
# Subtracting the midpoint of current cash-capex guidance is only a scale check;
# it is not a forecast or a substitute for the policy owner-cash-flow bridge.
$plan2024NormalizedCfo = [decimal]47
$plan2030CfoGrowth = [decimal]35
$cashCapexMidpoint = ([decimal]27 + [decimal]29) / [decimal]2
$plan2030PreWcOwnerCashScale = $plan2024NormalizedCfo + $plan2030CfoGrowth - $cashCapexMidpoint

$outcomes = @(
    [ordered]@{ ID='O1'; Name='Core delivery'; Probability=[decimal]0.44; OwnerCashMargin=[decimal]0.14; OwnerCashLow=[decimal]48; OwnerCashHigh=[decimal]56 },
    [ordered]@{ ID='O2'; Name='Technology breakout'; Probability=[decimal]0.12; OwnerCashMargin=[decimal]0.18; OwnerCashLow=[decimal]60; OwnerCashHigh=[decimal]72 },
    [ordered]@{ ID='O3'; Name='Mature harvest'; Probability=[decimal]0.27; OwnerCashMargin=[decimal]0.10; OwnerCashLow=[decimal]32; OwnerCashHigh=[decimal]42 },
    [ordered]@{ ID='O4'; Name='Execution drag'; Probability=[decimal]0.13; OwnerCashMargin=[decimal]0.07; OwnerCashLow=[decimal]20; OwnerCashHigh=[decimal]30 },
    [ordered]@{ ID='O5'; Name='Demand reset'; Probability=[decimal]0.04; OwnerCashMargin=[decimal]0.03; OwnerCashLow=[decimal]8; OwnerCashHigh=[decimal]18 }
)

function Pct([decimal]$x) { return [decimal]100 * $x }

Write-Output 'Baseline owner-cash margins'
Write-Output ('Raw TTM: {0:N3} / {1:N3} = {2:N3}%' -f $ttmOwnerCash,$ttmRevenue,(Pct ($ttmOwnerCash/$ttmRevenue)))
Write-Output ('Excluding identified items: {0:N3} / {1:N3} = {2:N3}%' -f $ttmOwnerCashExIdentified,$ttmRevenue,(Pct ($ttmOwnerCashExIdentified/$ttmRevenue)))

Write-Output "`nManagement-plan scale check"
Write-Output ('2030 normalized CFO scale = {0:N0} + {1:N0} = {2:N0}' -f $plan2024NormalizedCfo,$plan2030CfoGrowth,($plan2024NormalizedCfo+$plan2030CfoGrowth))
Write-Output ('Less current capex midpoint {0:N0} = {1:N0} before working capital, other reinvestment and net borrowing' -f $cashCapexMidpoint,$plan2030PreWcOwnerCashScale)

$probabilityTotal = [decimal]0
$weightedMargin = [decimal]0
Write-Output "`nOutcome judgments"
foreach ($o in $outcomes) {
    $probabilityTotal += $o.Probability
    $weightedMargin += $o.Probability * $o.OwnerCashMargin
    Write-Output ('{0} {1,-20} probability {2:N2}% | end-state owner-cash margin {3:N1}% | owner cash ${4:N0}-${5:N0}bn' -f $o.ID,$o.Name,(Pct $o.Probability),(Pct $o.OwnerCashMargin),$o.OwnerCashLow,$o.OwnerCashHigh)
}

Write-Output ('Probability sum = {0:N12}' -f $probabilityTotal)
if ($probabilityTotal -ne [decimal]1) { throw 'Probabilities do not sum exactly to 1.' }
Write-Output ('Probability-weighted end-state owner-cash margin check = {0:N3}%' -f (Pct $weightedMargin))
