# NIKE Stage 5 (Compare): consensus date re-basing, earnings-gap decomposition,
# and outside-method valuation bridges. All monetary figures are USD millions
# except per-share values. Inputs are grouped here so later stages can rerun them.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

# Run constants and outcome probabilities.
[datetime]$ValuationDate = [datetime]'2026-11-26'
[decimal]$RunShares = 1484.2
[decimal]$RunRate = 0.0926
[decimal]$RunTerminalGrowth = 0.0380
[decimal]$ExcessAssets = 6378.27
[decimal[]]$Probabilities = @(0.40,0.35,0.20,0.05)

# Model periods end one and two years after the valuation date. O4 is a
# recovery state, so its forecast revenue and net income are zero.
[decimal[]]$ModelP1Revenue = @(41983.8,40880.2,38544.2,0)
[decimal[]]$ModelP2Revenue = @(41138.3,39112.7,34730.7,0)
[decimal[]]$ModelP1NetIncome = @(1771.8,1558.0,686.5,0)
[decimal[]]$ModelP2NetIncome = @(2145.5,1875.6,240.0,0)

# Consensus as of November 24, 2026 (Tenet/Intrinio and FMP aggregation).
# EPS is on the Street's adjusted basis. Net income is deliberately derived
# from EPS at the run's fixed share count to remove consensus share-count noise.
[decimal]$FY27Revenue = 42800
[decimal]$FY28Revenue = 42300
[decimal]$FY29Revenue = 43700
[decimal]$FY27EPS = 1.28
[decimal]$FY28EPS = 1.32
[decimal]$FY29EPS = 1.76
[decimal]$P1FY27Days = 186
[decimal]$P1FY28Days = 179
[decimal]$P1Days = 365
[decimal]$P2FY28Days = 187
[decimal]$P2FY29Days = 179
[decimal]$P2Days = 366

# Basis bridge: Q1 FY27 investment-portfolio interest income and the assets
# that earned it. The run removes income on excess assets before adding those
# assets to equity value. This applies the current portfolio yield to excess
# assets and taxes it at O1's P1/P2 rate. It is a diagnostic estimate, not an
# assertion about the composition of consensus.
[decimal]$Q1PortfolioInterestIncome = 71
[decimal]$QuarterAnnualizer = 4
[decimal]$Q1PortfolioAssets = 8368
[decimal]$O1P1P2TaxRate = 0.21

# Outside valuation conventions selected for a reproducible bridge.
[decimal]$MorningstarRate = 0.0900
[decimal]$RbcRate = 0.0850
[decimal]$RbcTerminalGrowth = 0.0250
[decimal]$EquityNoteRate = 0.0830
[decimal]$EquityNoteTerminalGrowth = 0.0250
[decimal]$EquityNoteShares = 1482.9
[decimal]$TrefisRate = 0.0910
[decimal]$TrefisTerminalGrowth = 0.0250

# Required known decimal calculation, using repeated division rather than Pow.
[decimal]$Known = 100
$Known = $Known / [decimal]1.10
$Known = $Known / [decimal]1.10
Write-Output ('KNOWN_CHECK=' + [decimal]::Round($Known,6).ToString('F6') + ';EXPECTED=82.644628')

function Get-ProbabilityWeighted([decimal[]]$Values) {
    [decimal]$Total = 0
    for ($i = 0; $i -lt $Values.Count; $i++) { $Total += $Values[$i] * $Probabilities[$i] }
    return $Total
}

[decimal]$ModelP1RevenueWeighted = Get-ProbabilityWeighted $ModelP1Revenue
[decimal]$ModelP2RevenueWeighted = Get-ProbabilityWeighted $ModelP2Revenue
[decimal]$ModelP1NetIncomeWeighted = Get-ProbabilityWeighted $ModelP1NetIncome
[decimal]$ModelP2NetIncomeWeighted = Get-ProbabilityWeighted $ModelP2NetIncome

[decimal]$ConsensusP1Revenue = (($FY27Revenue * $P1FY27Days) + ($FY28Revenue * $P1FY28Days)) / $P1Days
[decimal]$ConsensusP2Revenue = (($FY28Revenue * $P2FY28Days) + ($FY29Revenue * $P2FY29Days)) / $P2Days
[decimal]$ConsensusP1EPS = (($FY27EPS * $P1FY27Days) + ($FY28EPS * $P1FY28Days)) / $P1Days
[decimal]$ConsensusP2EPS = (($FY28EPS * $P2FY28Days) + ($FY29EPS * $P2FY29Days)) / $P2Days
[decimal]$ConsensusP1NetIncome = $ConsensusP1EPS * $RunShares
[decimal]$ConsensusP2NetIncome = $ConsensusP2EPS * $RunShares

[decimal]$O1P1EPS = $ModelP1NetIncome[0] / $RunShares
[decimal]$O1P2EPS = $ModelP2NetIncome[0] / $RunShares
[decimal]$WeightedP1EPS = $ModelP1NetIncomeWeighted / $RunShares
[decimal]$WeightedP2EPS = $ModelP2NetIncomeWeighted / $RunShares

[decimal]$ExcessAssetInterestPretax = (($Q1PortfolioInterestIncome * $QuarterAnnualizer) / $Q1PortfolioAssets) * $ExcessAssets
[decimal]$BasisP1 = $ExcessAssetInterestPretax * (1 - $O1P1P2TaxRate)
[decimal]$BasisP2 = $BasisP1
[decimal]$P1Gap = $ConsensusP1NetIncome - $ModelP1NetIncome[0]
[decimal]$P2Gap = $ConsensusP2NetIncome - $ModelP2NetIncome[0]
[decimal]$O1P1NetMargin = $ModelP1NetIncome[0] / $ModelP1Revenue[0]
[decimal]$O1P2NetMargin = $ModelP2NetIncome[0] / $ModelP2Revenue[0]
[decimal]$ScaleP1 = ($ConsensusP1Revenue - $ModelP1Revenue[0]) * $O1P1NetMargin
[decimal]$ScaleP2 = ($ConsensusP2Revenue - $ModelP2Revenue[0]) * $O1P2NetMargin
[decimal]$MarginP1 = $P1Gap - $BasisP1 - $ScaleP1
[decimal]$MarginP2 = $P2Gap - $BasisP2 - $ScaleP2

Write-Output ('CONSENSUS|P1|revenue=' + [decimal]::Round($ConsensusP1Revenue,1) + '|net_income=' + [decimal]::Round($ConsensusP1NetIncome,1) + '|eps=' + [decimal]::Round($ConsensusP1EPS,4))
Write-Output ('CONSENSUS|P2|revenue=' + [decimal]::Round($ConsensusP2Revenue,1) + '|net_income=' + [decimal]::Round($ConsensusP2NetIncome,1) + '|eps=' + [decimal]::Round($ConsensusP2EPS,4))
Write-Output ('MODEL_WEIGHTED|P1|revenue=' + [decimal]::Round($ModelP1RevenueWeighted,1) + '|net_income=' + [decimal]::Round($ModelP1NetIncomeWeighted,1) + '|eps=' + [decimal]::Round($WeightedP1EPS,4))
Write-Output ('MODEL_WEIGHTED|P2|revenue=' + [decimal]::Round($ModelP2RevenueWeighted,1) + '|net_income=' + [decimal]::Round($ModelP2NetIncomeWeighted,1) + '|eps=' + [decimal]::Round($WeightedP2EPS,4))
Write-Output ('MODEL_O1|P1|revenue=' + $ModelP1Revenue[0] + '|net_income=' + $ModelP1NetIncome[0] + '|eps=' + [decimal]::Round($O1P1EPS,4))
Write-Output ('MODEL_O1|P2|revenue=' + $ModelP2Revenue[0] + '|net_income=' + $ModelP2NetIncome[0] + '|eps=' + [decimal]::Round($O1P2EPS,4))
Write-Output ('GAP|P1|total=' + [decimal]::Round($P1Gap,1) + '|basis=' + [decimal]::Round($BasisP1,1) + '|scale=' + [decimal]::Round($ScaleP1,1) + '|margin=' + [decimal]::Round($MarginP1,1) + '|check=' + [decimal]::Round(($BasisP1+$ScaleP1+$MarginP1),1))
Write-Output ('GAP|P2|total=' + [decimal]::Round($P2Gap,1) + '|basis=' + [decimal]::Round($BasisP2,1) + '|scale=' + [decimal]::Round($ScaleP2,1) + '|margin=' + [decimal]::Round($MarginP2,1) + '|check=' + [decimal]::Round(($BasisP2+$ScaleP2+$MarginP2),1))

# Reuse the audited model mechanics without copying its formulas. Dot-sourcing
# retains Get-Model and the scenario inputs; its normal report output is hidden.
. .\03-model-dcf.ps1 | Out-Null

function Get-WeightedValueAt([decimal]$Rate, [decimal]$Growth) {
    $script:TerminalGrowth = $Growth
    [decimal]$Value = 0
    foreach ($Scenario in $Scenarios) {
        $Result = Get-Model -Scenario $Scenario -Rate $Rate
        $Value += $Result.PerShare * $Scenario.Probability
    }
    # O4 remains zero under each bridge.
    return $Value
}

[decimal]$BaseValue = Get-WeightedValueAt $RunRate $RunTerminalGrowth
[decimal]$MorningstarRateValue = Get-WeightedValueAt $MorningstarRate $RunTerminalGrowth
[decimal]$RbcRateValue = Get-WeightedValueAt $RbcRate $RunTerminalGrowth
[decimal]$RbcRateGrowthValue = Get-WeightedValueAt $RbcRate $RbcTerminalGrowth
[decimal]$EquityNoteRateValue = Get-WeightedValueAt $EquityNoteRate $RunTerminalGrowth
[decimal]$EquityNoteRateGrowthValue = Get-WeightedValueAt $EquityNoteRate $EquityNoteTerminalGrowth
[decimal]$EquityNoteShareValue = $EquityNoteRateGrowthValue * ($RunShares / $EquityNoteShares)
[decimal]$TrefisRateValue = Get-WeightedValueAt $TrefisRate $RunTerminalGrowth
[decimal]$TrefisRateGrowthValue = Get-WeightedValueAt $TrefisRate $TrefisTerminalGrowth

Write-Output ('BRIDGE|BASE|value=' + [decimal]::Round($BaseValue,4))
Write-Output ('BRIDGE|MORNINGSTAR|rate_value=' + [decimal]::Round($MorningstarRateValue,4) + '|rate_effect=' + [decimal]::Round(($MorningstarRateValue-$BaseValue),4))
Write-Output ('BRIDGE|RBC|rate_value=' + [decimal]::Round($RbcRateValue,4) + '|rate_effect=' + [decimal]::Round(($RbcRateValue-$BaseValue),4) + '|rate_growth_value=' + [decimal]::Round($RbcRateGrowthValue,4) + '|growth_effect=' + [decimal]::Round(($RbcRateGrowthValue-$RbcRateValue),4))
Write-Output ('BRIDGE|EQUITY_NOTE|rate_value=' + [decimal]::Round($EquityNoteRateValue,4) + '|rate_effect=' + [decimal]::Round(($EquityNoteRateValue-$BaseValue),4) + '|rate_growth_value=' + [decimal]::Round($EquityNoteRateGrowthValue,4) + '|growth_effect=' + [decimal]::Round(($EquityNoteRateGrowthValue-$EquityNoteRateValue),4) + '|share_value=' + [decimal]::Round($EquityNoteShareValue,4) + '|share_effect=' + [decimal]::Round(($EquityNoteShareValue-$EquityNoteRateGrowthValue),4))
Write-Output ('BRIDGE|TREFIS|rate_value=' + [decimal]::Round($TrefisRateValue,4) + '|rate_effect=' + [decimal]::Round(($TrefisRateValue-$BaseValue),4) + '|rate_growth_value=' + [decimal]::Round($TrefisRateGrowthValue,4) + '|growth_effect=' + [decimal]::Round(($TrefisRateGrowthValue-$TrefisRateValue),4))

