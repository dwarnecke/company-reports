# ADNT compare-stage consensus rebasing and outside-method diagnostics.
# All monetary figures are USD millions except per-share figures.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

# Inputs: valuation basis and corrected Refute outcome set.
[decimal]$Shares = 76.300629
[decimal]$ProbA = 0.60
[decimal]$ProbB = 0.35
[decimal]$ProbC = 0.05
[decimal]$WeightedFairValue = 23.34

# Inputs: QDD/S&P-type normalized consensus, fiscal years ending September.
# QDD Research, ADNT, 20 November 2026. Net income is derived here from
# normalized EPS and this run's fixed diluted share count, rather than mixing
# the aggregator's separate net-income series with normalized EPS.
[decimal]$FY27Revenue = 14897
[decimal]$FY27EPS = 2.70
[decimal]$FY28Revenue = 15228
[decimal]$FY28EPS = 3.58
[decimal]$FY29Revenue = 15328
[decimal]$FY29EPS = 4.26

# Calendar weights: 24 November period ends; 310 days in the current fiscal
# year and 55 days in the following fiscal year (365-day convention).
[decimal]$CurrentFYWeight = [decimal]310 / [decimal]365
[decimal]$NextFYWeight = [decimal]55 / [decimal]365

# Primary-source purchase-accounting amortization forecast from ADNT FY2026
# Form 10-K: FY27 $41; FY28 $34; FY29 $34; FY30 $33; FY31 $33.
[decimal]$FY27Amortization = 41
[decimal]$FY28Amortization = 34
[decimal]$FY29Amortization = 34
[decimal]$FY30Amortization = 33
[decimal]$FY31Amortization = 33

# Inputs: corrected Refute schedules, most-likely outcome A and outcome B.
[decimal]$A1Revenue = 14930.245941979452054794520548
[decimal]$A1NetIncome = 189.28679970345829723269520537
[decimal]$A2Revenue = 15122.286123765308219178082192
[decimal]$A2NetIncome = 234.90385607166181347778500530
[decimal]$B1Revenue = 14833.616585130136986301369863
[decimal]$B1NetIncome = 154.11938179052802301372410945
[decimal]$B2Revenue = 14350.894266680342465753424658
[decimal]$B2NetIncome = 13.018745929426009863121623182

# Inputs: diagnostic application of the 3.5x FY27 EBITDA trading multiple
# mentioned in a secondary summary of UBS's $22 target. The article does not
# say that 3.5x is UBS's target methodology, so this is not a target bridge.
[decimal]$FY27EBITDAGuidanceLow = 900
[decimal]$FY27EBITDAGuidanceHigh = 925
[decimal]$UBSEBITDAMultiple = 3.5
[decimal]$ProFormaGrossDebt = 2358
[decimal]$BalanceSheetCash = 860

function Get-CalendarBlend {
    param([decimal]$CurrentFY, [decimal]$NextFY)
    return ($CurrentFY * $CurrentFYWeight) + ($NextFY * $NextFYWeight)
}

function Get-EPS {
    param([decimal]$NetIncome)
    return $NetIncome / $Shares
}

# Small known arithmetic check required by Common Policy.
[decimal]$KnownCheck = ([decimal]3 / [decimal]4) * [decimal]100
if ($KnownCheck -ne 75) { throw 'Decimal arithmetic check failed.' }
if (($ProbA + $ProbB + $ProbC) -ne 1) { throw 'Outcome probabilities do not sum to one.' }

# Rebase fiscal consensus onto the run's period ends and fixed share count.
[decimal]$ConsensusP1Revenue = Get-CalendarBlend $FY27Revenue $FY28Revenue
[decimal]$ConsensusP1EPS = Get-CalendarBlend $FY27EPS $FY28EPS
[decimal]$ConsensusP1NetIncome = $ConsensusP1EPS * $Shares
[decimal]$ConsensusP2Revenue = Get-CalendarBlend $FY28Revenue $FY29Revenue
[decimal]$ConsensusP2EPS = Get-CalendarBlend $FY28EPS $FY29EPS
[decimal]$ConsensusP2NetIncome = $ConsensusP2EPS * $Shares

# Probability-weighted operating series. Outcome C is a recovery valuation and
# has no going-concern income statement, so its operating series is zero.
[decimal]$P1WeightedRevenue = ($ProbA * $A1Revenue) + ($ProbB * $B1Revenue)
[decimal]$P1WeightedNetIncome = ($ProbA * $A1NetIncome) + ($ProbB * $B1NetIncome)
[decimal]$P2WeightedRevenue = ($ProbA * $A2Revenue) + ($ProbB * $B2Revenue)
[decimal]$P2WeightedNetIncome = ($ProbA * $A2NetIncome) + ($ProbB * $B2NetIncome)

# Correct the operating-balance-sheet amortization split. This does not change
# total D&A, net income, owner cash flow, or valuation.
[decimal]$CorrectedP1Amortization = Get-CalendarBlend $FY27Amortization $FY28Amortization
[decimal]$CorrectedP2Amortization = Get-CalendarBlend $FY28Amortization $FY29Amortization
[decimal]$CorrectedP3Amortization = Get-CalendarBlend $FY29Amortization $FY30Amortization
[decimal]$CorrectedP4Amortization = Get-CalendarBlend $FY30Amortization $FY31Amortization

# Consensus-to-outcome-A net-income gap. Basis adds back the filed purchase-
# accounting amortization because normalized consensus EPS excludes it. This is
# pretax under the model's cash-tax-floor convention; any different analyst tax
# treatment remains in the margin residual. Scale applies A's net margin to the
# revenue difference. Margin is the exact residual, so all three parts add.
[decimal]$GapP1 = $ConsensusP1NetIncome - $A1NetIncome
[decimal]$BasisP1 = $CorrectedP1Amortization
[decimal]$ScaleP1 = ($ConsensusP1Revenue - $A1Revenue) * ($A1NetIncome / $A1Revenue)
[decimal]$MarginP1 = $GapP1 - $BasisP1 - $ScaleP1
[decimal]$GapP2 = $ConsensusP2NetIncome - $A2NetIncome
[decimal]$BasisP2 = $CorrectedP2Amortization
[decimal]$ScaleP2 = ($ConsensusP2Revenue - $A2Revenue) * ($A2NetIncome / $A2Revenue)
[decimal]$MarginP2 = $GapP2 - $BasisP2 - $ScaleP2

if ([decimal]::Round(($BasisP1 + $ScaleP1 + $MarginP1) - $GapP1, 10) -ne 0) {
    throw 'Period-1 gap bridge does not add.'
}
if ([decimal]::Round(($BasisP2 + $ScaleP2 + $MarginP2) - $GapP2, 10) -ne 0) {
    throw 'Period-2 gap bridge does not add.'
}

# Multiple diagnostic only; it is not applied to the DCF and does not claim to
# reproduce UBS's undisclosed target methodology.
[decimal]$FY27EBITDAMidpoint = ($FY27EBITDAGuidanceLow + $FY27EBITDAGuidanceHigh) / 2
[decimal]$ConventionalNetDebt = $ProFormaGrossDebt - $BalanceSheetCash
[decimal]$UBSMultipleValue = (($FY27EBITDAMidpoint * $UBSEBITDAMultiple) - $ConventionalNetDebt) / $Shares
[decimal]$UBSEffectFromDCF = $UBSMultipleValue - $WeightedFairValue

$rows = @(
    [pscustomobject]@{ Period='P1'; Series='Consensus normalized'; Revenue=$ConsensusP1Revenue; NetIncome=$ConsensusP1NetIncome; EPS=$ConsensusP1EPS },
    [pscustomobject]@{ Period='P1'; Series='Model outcome A'; Revenue=$A1Revenue; NetIncome=$A1NetIncome; EPS=(Get-EPS $A1NetIncome) },
    [pscustomobject]@{ Period='P1'; Series='Model probability-weighted'; Revenue=$P1WeightedRevenue; NetIncome=$P1WeightedNetIncome; EPS=(Get-EPS $P1WeightedNetIncome) },
    [pscustomobject]@{ Period='P2'; Series='Consensus normalized'; Revenue=$ConsensusP2Revenue; NetIncome=$ConsensusP2NetIncome; EPS=$ConsensusP2EPS },
    [pscustomobject]@{ Period='P2'; Series='Model outcome A'; Revenue=$A2Revenue; NetIncome=$A2NetIncome; EPS=(Get-EPS $A2NetIncome) },
    [pscustomobject]@{ Period='P2'; Series='Model probability-weighted'; Revenue=$P2WeightedRevenue; NetIncome=$P2WeightedNetIncome; EPS=(Get-EPS $P2WeightedNetIncome) }
)

$gaps = @(
    [pscustomobject]@{ Period='P1'; Gap=$GapP1; Basis=$BasisP1; Scale=$ScaleP1; Margin=$MarginP1 },
    [pscustomobject]@{ Period='P2'; Gap=$GapP2; Basis=$BasisP2; Scale=$ScaleP2; Margin=$MarginP2 }
)

Write-Output "Known decimal check: $KnownCheck"
Write-Output 'Consensus and model series (USD millions except EPS):'
$rows | Format-Table -AutoSize
Write-Output 'Net-income gap bridge, consensus minus outcome A (USD millions):'
$gaps | Format-Table -AutoSize
Write-Output 'Corrected purchase-accounting amortization split (USD millions):'
[pscustomobject]@{ P1=$CorrectedP1Amortization; P2=$CorrectedP2Amortization; P3=$CorrectedP3Amortization; P4=$CorrectedP4Amortization } | Format-Table -AutoSize
Write-Output 'UBS convention diagnostic:'
[pscustomobject]@{ EBITDA_Midpoint=$FY27EBITDAMidpoint; Multiple=$UBSEBITDAMultiple; NetDebt=$ConventionalNetDebt; PerShare=$UBSMultipleValue; Effect=$UBSEffectFromDCF } | Format-Table -AutoSize

