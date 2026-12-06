$Known = [decimal]2 + [decimal]3
if ($Known -ne [decimal]5) { throw "Decimal arithmetic test failed" }

$Shares = [decimal]389.7
$ExcessAssets = [decimal]3799

function Discount-Factor([decimal]$Rate, [int]$Period) {
    $Factor = [decimal]1
    if ($Period -gt 0) {
        1..$Period | ForEach-Object { $Factor = $Factor * ([decimal]1 + $Rate) }
    }
    return [decimal]1 / $Factor
}

function Value-Case(
    [decimal[]]$OwnerCash,
    [decimal]$TerminalOwnerCash,
    [decimal]$Growth,
    [decimal]$Rate
) {
    $PVExplicit = [decimal]0
    0..9 | ForEach-Object {
        $PVExplicit = $PVExplicit + $OwnerCash[$_] * (Discount-Factor $Rate ($_ + 1))
    }
    $PVTerminal = [decimal]0
    if ($TerminalOwnerCash -ne 0) {
        $PVTerminal = ($TerminalOwnerCash / ($Rate - $Growth)) * (Discount-Factor $Rate 10)
    }
    $Unfloored = $PVExplicit + $PVTerminal + $ExcessAssets
    $Equity = if ($Unfloored -gt 0) { $Unfloored } else { [decimal]0 }
    return [pscustomobject]@{
        PVExplicit = $PVExplicit
        PVTerminal = $PVTerminal
        Unfloored = $Unfloored
        PerShare = $Equity / $Shares
    }
}

# TTM: FY2025 + nine months FY2026 - nine months FY2025.
$TTMRevenue = [decimal]23769 + [decimal]19776 - [decimal]17575
$TTMNetIncome = [decimal]7130 + [decimal]5428 - [decimal]5274
$TTMDA = [decimal]818 + [decimal]582 - [decimal]634
$TTMCapex = [decimal]179 + [decimal]180 - [decimal]145
$TTMWCInvestment = [decimal]-605 + [decimal]274 - [decimal]136
$TTMOwnerCash = $TTMNetIncome + $TTMDA - $TTMCapex - $TTMWCInvestment

$OldRate = [decimal]0.0505 + [decimal]0.0420
$CorrectedRate = [decimal]0.0498 + [decimal]0.0420
$Probabilities = @{ A=[decimal]0.25; B=[decimal]0.45; C=[decimal]0.18; D=[decimal]0.115; E=[decimal]0.005 }

# These arrays reproduce the displayed owner-cash schedules from model.md independently
# from their stated bridge. One-decimal display precision is sufficient to reproduce cents.
$Cases = @{
    A = [pscustomobject]@{
        Owner = [decimal[]]@(9015.9,10554.2,11890.5,12858.2,13177.5,14303.2,14963.3,15330.2,16589.7,17404.5)
        OldTerminal = [decimal]16861.4; NewTerminal = [decimal]16816.4; Growth = [decimal]0.03
        TerminalResidual = [decimal]2181.6; P1DA = [decimal]876; P1Capex = [decimal]292
    }
    B = [pscustomobject]@{
        Owner = [decimal[]]@(8800.0,9471.6,10034.4,10455.2,10843.4,11085.5,11260.2,11353.5,11444.1,11594.7)
        OldTerminal = [decimal]10911.4; NewTerminal = [decimal]10885.6; Growth = [decimal]0.0275
        TerminalResidual = [decimal]1145.0; P1DA = [decimal]856.5; P1Capex = [decimal]257.0
    }
    C = [pscustomobject]@{
        Owner = [decimal[]]@(7891.4,8330.8,8620.3,8783.3,8985.1,9099.8,9246.0,9334.3,9423.5,9476.5)
        OldTerminal = [decimal]9140.9; NewTerminal = [decimal]9121.5; Growth = [decimal]0.025
        TerminalResidual = [decimal]798.0; P1DA = [decimal]868; P1Capex = [decimal]280
    }
    D = [pscustomobject]@{
        Owner = [decimal[]]@(6949.4,6012.2,4905.7,3907.9,3484.0,3015.6,2699.4,2525.3,2436.5,2343.0)
        OldTerminal = [decimal]2193.3; NewTerminal = [decimal]2193.3; Growth = [decimal]0.01
        TerminalResidual = [decimal]332.5; P1DA = [decimal]801; P1Capex = [decimal]213.6
    }
    E = [pscustomobject]@{
        Owner = [decimal[]]@(5011.5,-5724.5,-10794.4,0,0,0,0,0,0,0)
        OldTerminal = [decimal]0; NewTerminal = [decimal]0; Growth = [decimal]0
        TerminalResidual = [decimal]0; P1DA = [decimal]804; P1Capex = [decimal]214.4
    }
}

Write-Output "TEST|2+3=$Known"
Write-Output "TTM|Revenue=$TTMRevenue|NetIncome=$TTMNetIncome|DA=$TTMDA|Capex=$TTMCapex|WCInvestment=$TTMWCInvestment|OwnerCash=$TTMOwnerCash"
Write-Output "RATE|Old=$OldRate|Corrected=$CorrectedRate"
Write-Output "Q3|OperatingMargin=$([decimal]2354/[decimal]6760)|DAAnnualized=$(([decimal]582-[decimal]367)*[decimal]4)|CapexAnnualized=$(([decimal]180-[decimal]95)*[decimal]4)"

$OldWeighted = [decimal]0
$NewWeighted = [decimal]0
foreach ($ID in @('A','B','C','D','E')) {
    $Case = $Cases[$ID]
    $Old = Value-Case $Case.Owner $Case.OldTerminal $Case.Growth $OldRate
    $New = Value-Case $Case.Owner $Case.NewTerminal $Case.Growth $CorrectedRate
    $OldWeighted = $OldWeighted + $Old.PerShare * $Probabilities[$ID]
    $NewWeighted = $NewWeighted + $New.PerShare * $Probabilities[$ID]
    Write-Output "VALUE|$ID|Old=$($Old.PerShare)|Corrected=$($New.PerShare)|Change=$($New.PerShare-$Old.PerShare)|OldPV10=$($Old.PVExplicit)|NewPV10=$($New.PVExplicit)|OldPVTV=$($Old.PVTerminal)|NewPVTV=$($New.PVTerminal)|NewUnfloored=$($New.Unfloored)"
}
Write-Output "WEIGHTED|Old=$OldWeighted|Corrected=$NewWeighted|Change=$($NewWeighted-$OldWeighted)"
Write-Output "PROBABILITY|$($Probabilities.A+$Probabilities.B+$Probabilities.C+$Probabilities.D+$Probabilities.E)"

# Joint, unapplied sensitivity: terminal residual reinvestment +/-25%, while
# replacing P1 D&A/capex with the actual Q3 annualized run rates of 860/340.
$JointDownWeighted = [decimal]0
$JointUpWeighted = [decimal]0
foreach ($ID in @('A','B','C','D','E')) {
    $Case = $Cases[$ID]
    $P1Effect = (([decimal]860 - $Case.P1DA) - ([decimal]340 - $Case.P1Capex)) * (Discount-Factor $CorrectedRate 1) / $Shares
    if ($ID -eq 'E') { $P1Effect = [decimal]0 } # the common-equity floor still binds
    $TerminalFullEffect = [decimal]0
    if ($ID -ne 'E') {
        $TerminalFullEffect = ($Case.TerminalResidual / ($CorrectedRate - $Case.Growth)) * (Discount-Factor $CorrectedRate 10) / $Shares
    }
    $Down = $P1Effect - [decimal]0.25 * $TerminalFullEffect
    $Up = $P1Effect + [decimal]0.25 * $TerminalFullEffect
    $JointDownWeighted = $JointDownWeighted + $Down * $Probabilities[$ID]
    $JointUpWeighted = $JointUpWeighted + $Up * $Probabilities[$ID]
    Write-Output "SENSITIVITY|$ID|Down=$Down|Up=$Up|P1RunRate=$P1Effect|TerminalFull=$TerminalFullEffect"
}
Write-Output "SENSITIVITY_WEIGHTED|Down=$JointDownWeighted|Up=$JointUpWeighted"
