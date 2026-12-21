$ErrorActionPreference = 'Stop'

# USD billions unless specified. Revenue anchors are conditional judgments.
$ttmRevenue = [decimal]0.960092
$revenueFY23 = [decimal]0.787647
$revenueFY25 = [decimal]0.943711
$revenueFY19 = [decimal]1.122599
$common = [ordered]@{
    Dawnzera = @([decimal]0.48, [decimal]0.55)
    OwnedNeurology = @([decimal]0.30, [decimal]0.45)
    OtherPartnershipsAndLegacy = @([decimal]0.42, [decimal]0.48)
}
$lipid = @{
    Broad = @([decimal]1.30, [decimal]1.35)
    Restricted = @([decimal]0.34, [decimal]0.30)
}
$spinraza = @{
    Scheduled = @([decimal]0.16, [decimal]0.05)
    Early = @([decimal]0.06, [decimal]0.04)
}
$diranersen = @{
    Commercial = @([decimal]0.12, [decimal]0.70)
    NoLaunch = @([decimal]0, [decimal]0)
}
$outcomes = @(
    @{ Id='A'; Lipid='Broad';      Spin='Scheduled'; Diranersen='NoLaunch';    Probability=[decimal]0.35 }
    @{ Id='B'; Lipid='Restricted'; Spin='Scheduled'; Diranersen='NoLaunch';    Probability=[decimal]0.25 }
    @{ Id='C'; Lipid='Broad';      Spin='Scheduled'; Diranersen='Commercial'; Probability=[decimal]0.10 }
    @{ Id='D'; Lipid='Restricted'; Spin='Scheduled'; Diranersen='Commercial'; Probability=[decimal]0.10 }
    @{ Id='E'; Lipid='Broad';      Spin='Early';     Diranersen='NoLaunch';    Probability=[decimal]0.05 }
    @{ Id='F'; Lipid='Restricted'; Spin='Early';     Diranersen='NoLaunch';    Probability=[decimal]0.05 }
    @{ Id='G'; Lipid='Broad';      Spin='Early';     Diranersen='Commercial'; Probability=[decimal]0.02 }
    @{ Id='H'; Lipid='Restricted'; Spin='Early';     Diranersen='Commercial'; Probability=[decimal]0.03 }
    @{ Id='I'; Probability=[decimal]0.05 }
)
[decimal]$lipidPoolToday = 2300000
[decimal]$lipidPoolP10 = 2500000
[decimal]$haePoolToday = 8000
[decimal]$haePoolP10 = 8500
[decimal]$adPoolP10 = 11000000
[decimal]$currentTryngolzaQuarter = 9329000
[decimal]$currentDawnzeraQuarter = 36773000
[decimal]$tryngolzaNetLow = 25000
[decimal]$tryngolzaNetHigh = 32000
[decimal]$dawnzeraNetToday = 300000
[decimal]$tryngolzaBroadP10 = 64000
[decimal]$tryngolzaRestrictedP10 = 15000
[decimal]$dawnzeraP10 = 1800
[decimal]$diranersenUSP10 = 100000

function Get-AnnualGrowth([decimal]$Start, [decimal]$End, [int]$Years) {
    $target = $End / $Start
    [decimal]$low = 0
    [decimal]$high = 1 + $target
    for ($iteration = 0; $iteration -lt 72; $iteration++) {
        $midpoint = ($low + $high) / 2
        [decimal]$power = 1
        for ($year = 0; $year -lt $Years; $year++) { $power *= $midpoint }
        if ($power -lt $target) { $low = $midpoint } else { $high = $midpoint }
    }
    ($low + $high) / 2 - 1
}

if ([decimal]::Round((Get-AnnualGrowth 100 121 2), 8) -ne [decimal]0.10) {
    throw 'Compound growth check failed.'
}
[decimal]$totalProbability = 0
foreach ($outcome in $outcomes) { $totalProbability += $outcome.Probability }
if ($totalProbability -ne [decimal]1) { throw "Probabilities total $totalProbability." }

foreach ($outcome in $outcomes) {
    if ($outcome.Id -eq 'I') { continue }
    $period5 = $common.Dawnzera[0] + $common.OwnedNeurology[0] + $common.OtherPartnershipsAndLegacy[0] + $lipid[$outcome.Lipid][0] + $spinraza[$outcome.Spin][0] + $diranersen[$outcome.Diranersen][0]
    $period10 = $common.Dawnzera[1] + $common.OwnedNeurology[1] + $common.OtherPartnershipsAndLegacy[1] + $lipid[$outcome.Lipid][1] + $spinraza[$outcome.Spin][1] + $diranersen[$outcome.Diranersen][1]
    '{0} probability {1:N2} | P5 {2:N2} ({3:P1}) | P10 {4:N2} ({5:P1}) | P5 to P10 {6:P1}' -f $outcome.Id, $outcome.Probability, $period5, (Get-AnnualGrowth $ttmRevenue $period5 5), $period10, (Get-AnnualGrowth $ttmRevenue $period10 10), (Get-AnnualGrowth $period5 $period10 5)
}
'I probability {0:N2} | restructuring' -f $outcomes[-1].Probability
'FY23 to FY25 CAGR: {0:P2}; FY19 to FY25 CAGR: {1:P2}' -f (Get-AnnualGrowth $revenueFY23 $revenueFY25 2), (Get-AnnualGrowth $revenueFY19 $revenueFY25 6)
'Current US lipid penetration proxy: {0:P3} to {1:P3}' -f ($currentTryngolzaQuarter * 4 / $tryngolzaNetHigh / $lipidPoolToday), ($currentTryngolzaQuarter * 4 / $tryngolzaNetLow / $lipidPoolToday)
'P10 US lipid penetration: broad {0:P2}, restricted {1:P2}' -f ($tryngolzaBroadP10 / $lipidPoolP10), ($tryngolzaRestrictedP10 / $lipidPoolP10)
'US HAE penetration: today {0:P1}, P10 {1:P1}' -f ($currentDawnzeraQuarter * 4 / $dawnzeraNetToday / $haePoolToday), ($dawnzeraP10 / $haePoolP10)
'P10 US early Alzheimer penetration: {0:P2}' -f ($diranersenUSP10 / $adPoolP10)
'Probability total: {0:N2}' -f $totalProbability
