[CmdletBinding()]
param()

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

# Inputs. Monetary amounts are USD millions; share counts are millions.
[decimal]$ConsensusFy2026Revenue = 57800
[decimal]$ConsensusFy2027Revenue = 67000
[decimal]$ConsensusFy2028Revenue = 76400
[decimal]$ConsensusFy2026NonGaapNetIncome = 6900
[decimal]$ConsensusFy2027NonGaapNetIncome = 8900
[decimal]$ConsensusFy2028NonGaapNetIncome = 11100
[decimal]$MorningstarWacc = 0.087
[decimal]$MorningstarProjectedShares = 2104
[decimal]$EquityNoteWacc = 0.095
[decimal]$EquityNoteTerminalGrowth = 0.025
[decimal]$EquityNoteDilutedShares = 2119.689

# Load the independently recomputed, refute-corrected scenarios and formulas.
. "$PSScriptRoot\04-refute-audit.ps1" | Out-Null

function Get-WeightedValue {
    param(
        [decimal]$Rate,
        [Nullable[decimal]]$OverrideGrowth = $null,
        [decimal]$ShareDenominator = $DilutedShares
    )
    [decimal]$weightedEquity = 0
    foreach ($scenario in $Scenarios) {
        $scenarioForRun = $scenario
        if ($null -ne $OverrideGrowth) {
            $scenarioForRun = $scenario.PSObject.Copy()
            $scenarioForRun.G = [decimal]$OverrideGrowth
        }
        $valuation = Invoke-AuditValuation -Scenario $scenarioForRun -Rate $Rate -AcquiredDebtAtEndP1 $DeliveryHeroGrossDebtUsd -NciRate 0.03
        $weightedEquity += $scenario.Probability * $valuation.PerShare * $DilutedShares
    }
    return $weightedEquity / $ShareDenominator
}

if ((Get-AuditPower 1.05 2) -ne [decimal]1.1025) { throw 'Decimal power check failed.' }

[decimal]$weightedP1Revenue = 0
[decimal]$weightedP1NetIncome = 0
[decimal]$weightedP2Revenue = 0
[decimal]$weightedP2NetIncome = 0
foreach ($scenario in $Scenarios) {
    $result = $CorrectedResults | Where-Object Id -eq $scenario.Id
    $weightedP1Revenue += $scenario.Probability * $result.Rows[0].Revenue
    $weightedP1NetIncome += $scenario.Probability * $result.Rows[0].NetIncomeCommon
    $weightedP2Revenue += $scenario.Probability * $result.Rows[1].Revenue
    $weightedP2NetIncome += $scenario.Probability * $result.Rows[1].NetIncomeCommon
}

$o2 = $CorrectedResults | Where-Object Id -eq 'O2'
[decimal]$o2P1Revenue = $o2.Rows[0].Revenue
[decimal]$o2P1NetIncome = $o2.Rows[0].NetIncomeCommon
[decimal]$o2P2Revenue = $o2.Rows[1].Revenue
[decimal]$o2P2NetIncome = $o2.Rows[1].NetIncomeCommon

# Rebase calendar-year consensus to periods ending November 26. Day weighting
# would introduce false precision; one month of the opening calendar year and
# eleven months of the following calendar year are used for each annual period.
[decimal]$consensusP1Revenue = ($ConsensusFy2026Revenue / 12) + (11 * $ConsensusFy2027Revenue / 12)
[decimal]$consensusP1NetIncome = ($ConsensusFy2026NonGaapNetIncome / 12) + (11 * $ConsensusFy2027NonGaapNetIncome / 12)
[decimal]$consensusP2Revenue = ($ConsensusFy2027Revenue / 12) + (11 * $ConsensusFy2028Revenue / 12)
[decimal]$consensusP2NetIncome = ($ConsensusFy2027NonGaapNetIncome / 12) + (11 * $ConsensusFy2028NonGaapNetIncome / 12)

[decimal]$p1Gap = $consensusP1NetIncome - $o2P1NetIncome
[decimal]$p2Gap = $consensusP2NetIncome - $o2P2NetIncome
[decimal]$p1Scale = ($consensusP1Revenue - $o2P1Revenue) * ($o2P1NetIncome / $o2P1Revenue)
[decimal]$p2Scale = ($consensusP2Revenue - $o2P2Revenue) * ($o2P2NetIncome / $o2P2Revenue)
[decimal]$p1BasisPlusMargin = $p1Gap - $p1Scale
[decimal]$p2BasisPlusMargin = $p2Gap - $p2Scale

[decimal]$baseWeighted = Get-WeightedValue -Rate $DiscountRate
[decimal]$morningstarRateOnly = Get-WeightedValue -Rate $MorningstarWacc
[decimal]$morningstarRateAndShares = Get-WeightedValue -Rate $MorningstarWacc -ShareDenominator $MorningstarProjectedShares
[decimal]$equityNoteRateOnly = Get-WeightedValue -Rate $EquityNoteWacc
[decimal]$equityNoteRateAndGrowth = Get-WeightedValue -Rate $EquityNoteWacc -OverrideGrowth $EquityNoteTerminalGrowth
[decimal]$equityNoteRateGrowthShares = Get-WeightedValue -Rate $EquityNoteWacc -OverrideGrowth $EquityNoteTerminalGrowth -ShareDenominator $EquityNoteDilutedShares

Write-Output ("SANITY|1.05^2={0}|ProbabilitySum={1}|CorrectedWeightedValue={2:N4}" -f (Get-AuditPower 1.05 2),(($Scenarios | Measure-Object -Property Probability -Sum).Sum),$baseWeighted)
Write-Output 'CONSENSUS|Period|Series|Revenue|NetIncome|EPS'
Write-Output ("CONSENSUS|P1|ProbabilityWeightedModel|{0:N1}|{1:N1}|{2:N4}" -f $weightedP1Revenue,$weightedP1NetIncome,($weightedP1NetIncome/$DilutedShares))
Write-Output ("CONSENSUS|P1|O2MostLikely|{0:N1}|{1:N1}|{2:N4}" -f $o2P1Revenue,$o2P1NetIncome,($o2P1NetIncome/$DilutedShares))
Write-Output ("CONSENSUS|P1|RebasedConsensusNonGAAP|{0:N1}|{1:N1}|{2:N4}" -f $consensusP1Revenue,$consensusP1NetIncome,($consensusP1NetIncome/$DilutedShares))
Write-Output ("CONSENSUS|P2|ProbabilityWeightedModel|{0:N1}|{1:N1}|{2:N4}" -f $weightedP2Revenue,$weightedP2NetIncome,($weightedP2NetIncome/$DilutedShares))
Write-Output ("CONSENSUS|P2|O2MostLikely|{0:N1}|{1:N1}|{2:N4}" -f $o2P2Revenue,$o2P2NetIncome,($o2P2NetIncome/$DilutedShares))
Write-Output ("CONSENSUS|P2|RebasedConsensusNonGAAP|{0:N1}|{1:N1}|{2:N4}" -f $consensusP2Revenue,$consensusP2NetIncome,($consensusP2NetIncome/$DilutedShares))
Write-Output 'GAP|Period|ConsensusMinusO2NetIncome|Scale|BasisPlusMarginUnallocated'
Write-Output ("GAP|P1|{0:N1}|{1:N1}|{2:N1}" -f $p1Gap,$p1Scale,$p1BasisPlusMargin)
Write-Output ("GAP|P2|{0:N1}|{1:N1}|{2:N1}" -f $p2Gap,$p2Scale,$p2BasisPlusMargin)
Write-Output 'BRIDGE|Method|Step|Value|Effect'
Write-Output ("BRIDGE|MorningstarFeb2026|RunDiscountRate9.26to8.7|{0:N4}|{1:N4}" -f $morningstarRateOnly,($morningstarRateOnly-$baseWeighted))
Write-Output ("BRIDGE|MorningstarFeb2026|ThenShares2050.324to2104|{0:N4}|{1:N4}" -f $morningstarRateAndShares,($morningstarRateAndShares-$morningstarRateOnly))
Write-Output ("BRIDGE|EquityNote|RunDiscountRate9.26to9.5|{0:N4}|{1:N4}" -f $equityNoteRateOnly,($equityNoteRateOnly-$baseWeighted))
Write-Output ("BRIDGE|EquityNote|ThenAllTerminalGrowthTo2.5|{0:N4}|{1:N4}" -f $equityNoteRateAndGrowth,($equityNoteRateAndGrowth-$equityNoteRateOnly))
Write-Output ("BRIDGE|EquityNote|ThenShares2050.324to2119.689|{0:N4}|{1:N4}" -f $equityNoteRateGrowthShares,($equityNoteRateGrowthShares-$equityNoteRateAndGrowth))
