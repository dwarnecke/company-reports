$ErrorActionPreference = 'Stop'
Set-StrictMode -Version Latest

# LEN report-stage presentation calculations from the recorded analysis.
# USD millions except per-share amounts.

function D([string]$x) { [decimal]::Parse($x, [Globalization.CultureInfo]::InvariantCulture) }

[decimal]$self = ((D '100') + (D '50') - (D '25')) / (D '5')
if ($self -ne (D '25')) { throw 'Decimal arithmetic self-test failed' }
Write-Output "SELF TEST: (100+50-25)/5=$self [PASS]"

$segments = @(
    [pscustomobject]@{Name='East';Revenue=D '6970.209';PriorRevenue=D '8254.602';OperatingIncome=D '703.831'},
    [pscustomobject]@{Name='Central';Revenue=D '7756.137';PriorRevenue=D '7875.356';OperatingIncome=D '668.055'},
    [pscustomobject]@{Name='South Central';Revenue=D '5604.429';PriorRevenue=D '4787.125';OperatingIncome=D '493.114'},
    [pscustomobject]@{Name='West';Revenue=D '11909.080';PriorRevenue=D '12955.853';OperatingIncome=D '1116.257'},
    [pscustomobject]@{Name='Homebuilding Other';Revenue=D '26.825';PriorRevenue=D '33.490';OperatingIncome=D '33.995'},
    [pscustomobject]@{Name='Financial Services';Revenue=D '1198.197';PriorRevenue=D '1109.263';OperatingIncome=D '612.466'},
    [pscustomobject]@{Name='Multifamily';Revenue=D '680.627';PriorRevenue=D '411.537';OperatingIncome=D '-75.455'},
    [pscustomobject]@{Name='Lennar Other';Revenue=D '41.430';PriorRevenue=D '14.226';OperatingIncome=D '-19.099'}
)
[decimal]$totalRevenue = D '34186.934'

Write-Output "`nSEGMENT PRESENTATION METRICS"
Write-Output 'Segment | Revenue share | Revenue growth | Operating margin'
foreach ($s in $segments) {
    [decimal]$share = $s.Revenue/$totalRevenue
    [decimal]$growth = $s.Revenue/$s.PriorRevenue-(D '1')
    [decimal]$margin = $s.OperatingIncome/$s.Revenue
    Write-Output ("{0} | {1:P1} | {2:P1} | {3:P1}" -f $s.Name,$share,$growth,$margin)
}

$outcomes = @(
    [pscustomobject]@{Name='Manufacturing Flywheel';Probability=D '0.27';Value=D '178.74041958468395435524353959'},
    [pscustomobject]@{Name='Incentive Equilibrium';Probability=D '0.50';Value=D '59.17918434198191502728498013'},
    [pscustomobject]@{Name='Land-Bank Unwind';Probability=D '0.21';Value=D '0'},
    [pscustomobject]@{Name='Funding Break';Probability=D '0.02';Value=D '0'}
)
[decimal]$probabilityTotal = D '0'
[decimal]$weightedValue = D '0'
foreach ($o in $outcomes) {
    $probabilityTotal += $o.Probability
    $weightedValue += $o.Probability*$o.Value
}
Write-Output "`nVALUATION CHECK"
Write-Output ("Probability={0:N12}; weighted value={1:N12}; rounded whole dollar={2:N0}" -f $probabilityTotal,$weightedValue,[decimal]::Round($weightedValue,0,[MidpointRounding]::AwayFromZero))

$sensitivities = @(
    [pscustomobject]@{Name='Manufacturing Flywheel';LowerRate=D '213.50716219981436901869127376';HigherRate=D '153.25284348344663310896440257';NoBorrow=D '173.42778751532436122630459344'},
    [pscustomobject]@{Name='Incentive Equilibrium';LowerRate=D '70.392804009337461708620020176';HigherRate=D '50.956227612258066413030398843';NoBorrow=D '51.571539602487711553972244652'},
    [pscustomobject]@{Name='Land-Bank Unwind';LowerRate=D '0';HigherRate=D '0';NoBorrow=D '0'},
    [pscustomobject]@{Name='Funding Break';LowerRate=D '0';HigherRate=D '0';NoBorrow=D '0'}
)
Write-Output "`nSENSITIVITY PRESENTATION"
Write-Output 'Outcome | Base minus 100 bp | Base plus 100 bp | Without new borrowing'
foreach ($s in $sensitivities) {
    Write-Output ("{0} | {1:N0} | {2:N0} | {3:N0}" -f $s.Name,$s.LowerRate,$s.HigherRate,$s.NoBorrow)
}

