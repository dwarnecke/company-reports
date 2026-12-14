$ErrorActionPreference = 'Stop'

# EIA Uranium Marketing Annual Report, tables S1a and S1b. Volumes in million lb U3O8e.
$usDeliveries = [ordered]@{
    '2008' = @(53.4, 45.88)
    '2009' = @(49.8, 45.86)
    '2010' = @(46.6, 49.29)
    '2011' = @(54.8, 55.64)
    '2012' = @(57.5, 54.99)
    '2018' = @(40.3, 38.81)
    '2020' = @(48.9, 33.27)
    '2022' = @(40.5, 39.08)
    '2024' = @(55.9, 52.71)
    '2025' = @(46.9, 58.46)
}
# EIA Annual Energy Review Table 9.3, U.S. utility domestic-supplier purchases only.
$oldDomesticPeak = @([decimal]32.6, [decimal]34.65)
$oldDomesticTrough = @([decimal]15.5, [decimal]13.14)

# Judgmental figures. Shares of global annual reactor needs, in million lb U3O8e.
$marketNow = [decimal]175
$marketP10 = [decimal]245
$priceP5 = [decimal]75
$priceP10 = [decimal]70
$troughPriceMultiple = [decimal]0.71
$troughDeliveryMultiple = [decimal]0.70
$poundsPerKgU = [decimal]2.5998
$wnaTodayTonnesU = [decimal]68920
$neaTodayTonnesU = [decimal]64500
$outcomes = @(
    [pscustomobject]@{Id='A'; Probability=[decimal]0.55; P5=24; P10=16}
    [pscustomobject]@{Id='B'; Probability=[decimal]0.10; P5=24; P10=25}
    [pscustomobject]@{Id='C'; Probability=[decimal]0.15; P5=8; P10=14}
    [pscustomobject]@{Id='D'; Probability=[decimal]0.10; P5=0; P10=24}
    [pscustomobject]@{Id='E'; Probability=[decimal]0.05; P5=0; P10=0}
    [pscustomobject]@{Id='F'; Probability=[decimal]0.05; P5=$null; P10=$null}
)

function Get-YearlyGrowth([decimal]$start, [decimal]$end, [int]$years) {
    if ($start -eq 0) { return 'undefined' }
    $ratio = $end / $start
    $low = [decimal]0
    $high = [decimal]1 + $ratio
    for ($step = 0; $step -lt 70; $step++) {
        $mid = ($low + $high) / [decimal]2
        $compounded = [decimal]1
        for ($year = 0; $year -lt $years; $year++) { $compounded *= $mid }
        if ($compounded -gt $ratio) { $high = $mid } else { $low = $mid }
    }
    return '{0:P2}' -f (($low + $high) / [decimal]2 - [decimal]1)
}

if ((Get-YearlyGrowth 100 121 2) -ne ('{0:P2}' -f [decimal]0.10)) { throw 'Growth arithmetic check failed.' }
$probabilityTotal = [decimal]0
foreach ($outcome in $outcomes) { $probabilityTotal += $outcome.Probability }
if ($probabilityTotal -ne 1) { throw 'Outcome probabilities must total 1.' }

$spending = @{}
foreach ($item in $usDeliveries.GetEnumerator()) {
    $spending[$item.Key] = [decimal]$item.Value[0] * [decimal]$item.Value[1]
    'EIA U.S. deliveries {0}: USD {1:N2} million' -f $item.Key, $spending[$item.Key]
}
'2008 to 2009: {0:P2}' -f ($spending['2009'] / $spending['2008'] - [decimal]1)
'2012 to 2018: {0:P2}' -f ($spending['2018'] / $spending['2012'] - [decimal]1)
'2024 to 2025: {0:P2}' -f ($spending['2025'] / $spending['2024'] - [decimal]1)
$oldPeakSpending = $oldDomesticPeak[0] * $oldDomesticPeak[1]
$oldTroughSpending = $oldDomesticTrough[0] * $oldDomesticTrough[1]
'1981-1993 U.S. domestic-supplier delivery spend: USD {0:N2}m to USD {1:N2}m ({2:P2})' -f `
    $oldPeakSpending, $oldTroughSpending, ($oldTroughSpending / $oldPeakSpending - [decimal]1)
'Industry delivery revenue reduction in modeled trough: {0:P2}' -f ([decimal]1 - $troughPriceMultiple * $troughDeliveryMultiple)
'Market yearly growth: {0}' -f (Get-YearlyGrowth $marketNow $marketP10 10)
'Historic reference ranges in million lb U3O8e, WNA and NEA/IAEA: {0:N2} and {1:N2}' -f `
    ($wnaTodayTonnesU * $poundsPerKgU / [decimal]1000), ($neaTodayTonnesU * $poundsPerKgU / [decimal]1000)
'P10 midpoint in tonnes of uranium: {0:N0}' -f ($marketP10 * [decimal]1000 / $poundsPerKgU)

foreach ($outcome in $outcomes) {
    if ($null -eq $outcome.P5) {
        '{0} | Default or restructuring | {1:P0}' -f $outcome.Id, $outcome.Probability
        continue
    }
    $revenueP5 = $priceP5 * [decimal]$outcome.P5
    $revenueP10 = $priceP10 * [decimal]$outcome.P10
    '{0} | {1:P0} | P5 USD {2:N0}m | P10 USD {3:N0}m | P10 share {4:P2} | P5-P10 yearly growth {5}' -f `
        $outcome.Id, $outcome.Probability, $revenueP5, $revenueP10, `
        ([decimal]$outcome.P10 / $marketP10), (Get-YearlyGrowth $revenueP5 $revenueP10 5)
}
