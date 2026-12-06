$ErrorActionPreference = 'Stop'

# Report inputs. USD millions except per-share values and ratios.
$outcomes = @(
    [pscustomobject]@{Name='Integrated standard';Probability=[decimal]0.45;FairValue=[decimal]215.08},
    [pscustomobject]@{Name='Competitive diffusion';Probability=[decimal]0.30;FairValue=[decimal]111.01},
    [pscustomobject]@{Name='Order digestion';Probability=[decimal]0.15;FairValue=[decimal]94.64},
    [pscustomobject]@{Name='Execution breach';Probability=[decimal]0.09;FairValue=[decimal]49.03},
    [pscustomobject]@{Name='Financial distress';Probability=[decimal]0.01;FairValue=[decimal]0.00}
)
[decimal]$regularSessionClose = 173.81
[decimal]$fy25TotalRevenue = 10229.9
$segments = @(
    [pscustomobject]@{Name='Americas';Revenue=[decimal]6386.3;PriorRevenue=[decimal]4500.6;OperatingIncome=[decimal]1714.3},
    [pscustomobject]@{Name='Asia Pacific';Revenue=[decimal]2019.2;PriorRevenue=[decimal]1717.8;OperatingIncome=[decimal]222.1},
    [pscustomobject]@{Name='Europe, Middle East & Africa';Revenue=[decimal]1824.4;PriorRevenue=[decimal]1793.4;OperatingIncome=[decimal]377.4}
)

# Known decimal check using repeated multiplication.
[decimal]$knownFactor = 1
$knownFactor *= [decimal]1.10
$knownFactor *= [decimal]1.10
[decimal]$knownPv = [decimal]100 / $knownFactor
if ($knownPv -lt [decimal]82.64462 -or $knownPv -gt [decimal]82.64464) {
    throw 'Known repeated-multiplication check failed.'
}

[decimal]$weightedFairValue = 0
[decimal]$probabilitySum = 0
foreach ($outcome in $outcomes) {
    $weightedFairValue += $outcome.Probability * $outcome.FairValue
    $probabilitySum += $outcome.Probability
}
if ($probabilitySum -ne [decimal]1.00) { throw 'Probability sum failed.' }

[decimal]$quotePremium = $regularSessionClose - $weightedFairValue
[decimal]$quotePremiumPercent = ($regularSessionClose / $weightedFairValue) - 1

Write-Output ('Known PV check: {0:N8}' -f $knownPv)
Write-Output ('Probability sum: {0:N2}' -f $probabilitySum)
Write-Output ('Weighted fair value from printed final table: {0:N8}; report-rounded ${1:N0}' -f $weightedFairValue,$weightedFairValue)
Write-Output ('Regular close: ${0:N2}; difference: ${1:N4}; premium: {2:P2}' -f $regularSessionClose,$quotePremium,$quotePremiumPercent)
foreach ($segment in $segments) {
    [decimal]$share = $segment.Revenue / $fy25TotalRevenue
    [decimal]$growth = ($segment.Revenue / $segment.PriorRevenue) - 1
    [decimal]$margin = $segment.OperatingIncome / $segment.Revenue
    Write-Output ('{0}: revenue share {1:P2}; growth {2:P2}; operating margin {3:P2}' -f $segment.Name,$share,$growth,$margin)
}
