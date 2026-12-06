$ErrorActionPreference = 'Stop'

# Units are millions of equivalent mortgage scoring opportunities or USD millions.
# Periods are 12-month periods ending December 4. Inputs are research judgments.
$mortgageOpportunityP5 = [decimal]115
$mortgageOpportunityP10 = [decimal]110
$mortgageVolumePath = [decimal[]](115, 160, 98, 61, 82, 110) # P5 through P10
$historicalHmdaPeak = [decimal]15.007
$historicalHmdaTrough = [decimal]5.692
$softwareMarketP10 = [decimal]30000
$mortgageMarketApplicationsP10 = [decimal]11
$otherCreditApplicationsP10 = [decimal]209
$fy26QuarterlyMortgage = [decimal[]](127, 300, 282, 241)
$fy25QuarterlyMortgage = [decimal[]](80, 132, 144, 140)
$fy26Scores = [decimal]1652.222
$fy25Scores = [decimal]1168.575
$fy26Revenue = [decimal]2534.873
$fy25Revenue = [decimal]1990.869
$scenarios = @(
    [pscustomobject]@{ Id='A'; Probability=[decimal]0.30; Share5=[decimal]0.82; Share10=[decimal]0.80; Price5=[decimal]13; Price10=[decimal]16; Other5=[decimal]1050; Other10=[decimal]1400; Software5=[decimal]1350; Software10=[decimal]1850; OtherShare10=[decimal]0.75 }
    [pscustomobject]@{ Id='B'; Probability=[decimal]0.40; Share5=[decimal]0.65; Share10=[decimal]0.50; Price5=[decimal]8; Price10=[decimal]7; Other5=[decimal]1000; Other10=[decimal]1450; Software5=[decimal]1350; Software10=[decimal]1850; OtherShare10=[decimal]0.67 }
    [pscustomobject]@{ Id='C'; Probability=[decimal]0.20; Share5=[decimal]0.30; Share10=[decimal]0.20; Price5=[decimal]6; Price10=[decimal]4; Other5=[decimal]800; Other10=[decimal]900; Software5=[decimal]1300; Software10=[decimal]1750; OtherShare10=[decimal]0.50 }
    [pscustomobject]@{ Id='D'; Probability=[decimal]0.08; Share5=[decimal]0.65; Share10=[decimal]0.50; Price5=[decimal]8; Price10=[decimal]7; Other5=[decimal]1000; Other10=[decimal]1450; Software5=[decimal]1900; Software10=[decimal]3500; OtherShare10=[decimal]0.67 }
)
$distressProbability = [decimal]0.02

if (([decimal]0.1 + [decimal]0.2) -ne [decimal]0.3) { throw 'Decimal arithmetic check failed.' }
Write-Output 'Decimal check: 0.1 + 0.2 = 0.3'
$probability = $distressProbability
$fy26Mortgage = [decimal]0
$fy25Mortgage = [decimal]0
foreach ($quarter in $fy26QuarterlyMortgage) { $fy26Mortgage += $quarter }
foreach ($quarter in $fy25QuarterlyMortgage) { $fy25Mortgage += $quarter }
'FY2026 mortgage origination scores {0:N0}; other scores {1:N3}; mortgage share of Scores sales {2:P1}' -f $fy26Mortgage, ($fy26Scores - $fy26Mortgage), ($fy26Mortgage / $fy26Scores)
'FY2025 mortgage origination scores {0:N0}; other scores {1:N3}; FY2026 mortgage share of consolidated growth {2:P1}; FY2026 other Scores growth {3:P1}' -f $fy25Mortgage, ($fy25Scores - $fy25Mortgage), (($fy26Mortgage - $fy25Mortgage) / ($fy26Revenue - $fy25Revenue)), (($fy26Scores - $fy26Mortgage) / ($fy25Scores - $fy25Mortgage) - 1)
'Mortgage volume drawdown, HMDA 2021-23 {0:P2}; equivalent scenario P6-P8 {1:P2}' -f (1 - $historicalHmdaTrough / $historicalHmdaPeak), (1 - $mortgageVolumePath[3] / $mortgageVolumePath[1])
'Common mortgage demand P5-P10: {0}' -f ($mortgageVolumePath -join ', ')
foreach ($scenario in $scenarios) {
    $probability += $scenario.Probability
    $mortgage5 = $mortgageOpportunityP5 * $scenario.Share5 * $scenario.Price5
    $mortgage10 = $mortgageOpportunityP10 * $scenario.Share10 * $scenario.Price10
    $revenue5 = $mortgage5 + $scenario.Other5 + $scenario.Software5
    $revenue10 = $mortgage10 + $scenario.Other10 + $scenario.Software10
    $creditShare = ($mortgageMarketApplicationsP10 * $scenario.Share10 + $otherCreditApplicationsP10 * $scenario.OtherShare10) / ($mortgageMarketApplicationsP10 + $otherCreditApplicationsP10)
    '{0} ({1:P0}): P5 {2:N1} incl mortgage {3:N1}; P10 {4:N1} incl mortgage {5:N1}; mortgage opportunities served P10 {6:N1}m; US origination decision share {7:P1}; Software spending share {8:P1}' -f $scenario.Id, $scenario.Probability, $revenue5, $mortgage5, $revenue10, $mortgage10, ($mortgageOpportunityP10 * $scenario.Share10), $creditShare, ($scenario.Software10 / $softwareMarketP10)
}
if ($probability -ne [decimal]1) { throw 'Outcome probabilities must add to one.' }
'E (distress): {0:P0}. Probability total: {1:P0}.' -f $distressProbability, $probability
