# USD billions for revenue, GMV and market value. See the research source notes.
$fy23Revenue = [decimal]2.276
$fy24Revenue = [decimal]2.811
$fy25Revenue = [decimal]3.509
$ttmRevenue = [decimal]4.145
$ttmReceivablesGains = [decimal]0.252
$q4PriorGmv = [decimal]38.7
$q1Gmv = [decimal]33.7
$q2Gmv = [decimal]36.6
$q3Gmv = [decimal]36.053
$gprPaymentAppPos2025 = [decimal]10600
$gprPaymentAppPosShare2025 = [decimal]0.37
$gprPosGrowth = [decimal]0.034
$juniperOnlineMarket2026 = [decimal]8900
$longRunRetailPaymentGrowth = [decimal]0.04
$scenarios = @(
    [pscustomobject]@{ ID='A'; Probability=[decimal]0.45; P5=[decimal]8; P10=[decimal]12.5 }
    [pscustomobject]@{ ID='B'; Probability=[decimal]0.20; P5=[decimal]10.5; P10=[decimal]20 }
    [pscustomobject]@{ ID='C'; Probability=[decimal]0.10; P5=[decimal]9.5; P10=[decimal]16 }
    [pscustomobject]@{ ID='D'; Probability=[decimal]0.20; P5=[decimal]5.5; P10=[decimal]6.5 }
    [pscustomobject]@{ ID='E'; Probability=[decimal]0.04; P5=[decimal]3.8; P10=[decimal]4.8 }
    [pscustomobject]@{ ID='F'; Probability=[decimal]0.01; P5=$null; P10=$null }
)

function Get-AnnualGrowthRate([decimal]$Start, [decimal]$End, [int]$Years) {
    $targetFactor = $End / $Start
    $low = [decimal]0
    $high = [decimal]4
    for ($i = 0; $i -lt 80; $i++) {
        $candidate = ($low + $high) / 2
        $factor = [decimal]1
        for ($year = 0; $year -lt $Years; $year++) { $factor *= $candidate }
        if ($factor -lt $targetFactor) { $low = $candidate } else { $high = $candidate }
    }
    return (($low + $high) / 2) - 1
}

$check = Get-AnnualGrowthRate 100 121 2
if ($check -lt [decimal]0.0999999 -or $check -gt [decimal]0.1000001) { throw 'Expected the 100 to 121 two-year CAGR to be 10%.' }
$ttmGmv = $q4PriorGmv + $q1Gmv + $q2Gmv + $q3Gmv
$marketNow = $gprPaymentAppPos2025 / $gprPaymentAppPosShare2025 * (1 + $gprPosGrowth) + $juniperOnlineMarket2026
$marketP10 = $marketNow
for ($year = 0; $year -lt 10; $year++) { $marketP10 *= (1 + $longRunRetailPaymentGrowth) }
$referenceYield = ($ttmRevenue - $ttmReceivablesGains) / $ttmGmv
$probabilitySum = [decimal]0
foreach ($scenario in $scenarios) { $probabilitySum += $scenario.Probability }
if ($probabilitySum -ne [decimal]1) { throw 'Outcome probabilities must sum to one.' }

'Historical growth FY24 {0:P2}; FY25 {1:P2}; FY23 to FY25 {2:P2} CAGR' -f ($fy24Revenue/$fy23Revenue-1), ($fy25Revenue/$fy24Revenue-1), (Get-AnnualGrowthRate $fy23Revenue $fy25Revenue 2)
'TTM GMV ${0:N2}bn; market today ${1:N2}bn and at P10 ${2:N2}bn; today share {3:P3}; reference revenue/GMV ex booked receivable gains {4:P3}; reported yield {5:P3}' -f $ttmGmv, $marketNow, $marketP10, ($ttmGmv/$marketNow), $referenceYield, ($ttmRevenue/$ttmGmv)
foreach ($scenario in $scenarios) {
    if ($null -eq $scenario.P5) {
        '{0} p={1:P0}; resolution, no continuing company size' -f $scenario.ID, $scenario.Probability
        continue
    }
    $impliedGmv = $scenario.P10 / $referenceYield
    '{0} p={1:P0}; P5 ${2:N1}bn, P10 ${3:N1}bn; CAGRs {4:P2}, {5:P2}, years 6-10 {6:P2}; P10 GMV proxy ${7:N0}bn, P10 proxy share {8:P3}' -f $scenario.ID, $scenario.Probability, $scenario.P5, $scenario.P10, (Get-AnnualGrowthRate $ttmRevenue $scenario.P5 5), (Get-AnnualGrowthRate $ttmRevenue $scenario.P10 10), (Get-AnnualGrowthRate $scenario.P5 $scenario.P10 5), $impliedGmv, ($impliedGmv/$marketP10)
}
'Probability sum {0:P0}' -f $probabilitySum
