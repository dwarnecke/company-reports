# Molina Healthcare report presentation calculations
# Units: USD millions except per-share amounts and ratios.
# Arithmetic: [decimal]. Inputs are recorded analysis figures plus the permitted
# latest completed regular-session quote observed for 2026-11-24.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

[decimal]$latestAnnualRevenue = 45426d
$segments = @(
    [pscustomobject]@{Name='Medicaid';Revenue=32240d;PriorRevenue=30579d;OperatingIncome=2652d},
    [pscustomobject]@{Name='Medicare';Revenue=6235d;PriorRevenue=5542d;OperatingIncome=475d},
    [pscustomobject]@{Name='Marketplace';Revenue=4487d;PriorRevenue=2506d;OperatingIncome=423d},
    [pscustomobject]@{Name='Other';Revenue=177d;PriorRevenue=81d;OperatingIncome=23d}
)

$outcomes = @(
    [pscustomobject]@{Name='Rate Reset';Probability=0.40d;FairValue=263.73d},
    [pscustomobject]@{Name='Dual Flywheel';Probability=0.15d;FairValue=352.77d},
    [pscustomobject]@{Name='Policy Retreat';Probability=0.15d;FairValue=88.70d},
    [pscustomobject]@{Name='Contract Erosion';Probability=0.10d;FairValue=160.46d},
    [pscustomobject]@{Name='Cost Trap';Probability=0.15d;FairValue=0.00d},
    [pscustomobject]@{Name='Capital Break';Probability=0.05d;FairValue=0.00d}
)

[decimal]$regularSessionClose = 201.89d
[decimal]$debtShare = 0.48892989d

[decimal]$known = 10d/4d
if ($known -ne 2.5d) { throw 'Known decimal check failed.' }

[decimal]$probabilitySum = 0d
[decimal]$weightedFairValue = 0d
foreach ($outcome in $outcomes) {
    $probabilitySum += $outcome.Probability
    $weightedFairValue += $outcome.Probability*$outcome.FairValue
}
if ($probabilitySum -ne 1d) { throw "Probabilities sum to $probabilitySum." }

Write-Output ('CHECK|10/4=' + $known.ToString('0.0') + '|probability sum=' + $probabilitySum.ToString('0.00'))
foreach ($segment in $segments) {
    [decimal]$share = $segment.Revenue/$latestAnnualRevenue
    [decimal]$growth = $segment.Revenue/$segment.PriorRevenue-1d
    [decimal]$margin = $segment.OperatingIncome/$segment.Revenue
    Write-Output ('SEGMENT|' + $segment.Name + '|share=' + (100d*$share).ToString('0.0') +
        '%|growth=' + (100d*$growth).ToString('0.0') + '%|margin=' + (100d*$margin).ToString('0.0') + '%')
}
Write-Output ('VALUE|weighted exact=' + $weightedFairValue.ToString('0.0000') +
    '|weighted report=' + ([decimal]::Round($weightedFairValue,0,[System.MidpointRounding]::AwayFromZero)).ToString('0') +
    '|quote=' + $regularSessionClose.ToString('0.00') +
    '|quote report=' + ([decimal]::Round($regularSessionClose,0,[System.MidpointRounding]::AwayFromZero)).ToString('0') +
    '|quote less value=' + ($regularSessionClose-$weightedFairValue).ToString('0.0000') +
    '|debt share=' + (100d*$debtShare).ToString('0.0') + '%')
