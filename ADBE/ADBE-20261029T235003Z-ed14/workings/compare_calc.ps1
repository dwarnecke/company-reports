$Known = [decimal]2 + [decimal]3
if ($Known -ne [decimal]5) { throw "Decimal arithmetic test failed" }

$Shares = [decimal]389.7
$ExcessAssets = [decimal]3799
$RunRate = [decimal]0.0918
$OutsideRate = [decimal]0.1050
$Debt = [decimal]6363
$Probabilities = @{ A=[decimal]0.25; B=[decimal]0.45; C=[decimal]0.18; D=[decimal]0.115; E=[decimal]0.005 }

function Discount-Factor([decimal]$Rate, [int]$Period) {
    $Factor = [decimal]1
    if ($Period -gt 0) { 1..$Period | ForEach-Object { $Factor = $Factor * ([decimal]1 + $Rate) } }
    return [decimal]1 / $Factor
}

function Value-Case([decimal[]]$OwnerCash, [decimal]$TerminalOwnerCash, [decimal]$Growth, [decimal]$Rate) {
    $PV = [decimal]0
    0..9 | ForEach-Object { $PV = $PV + $OwnerCash[$_] * (Discount-Factor $Rate ($_ + 1)) }
    if ($TerminalOwnerCash -ne 0) {
        $PV = $PV + ($TerminalOwnerCash / ($Rate - $Growth)) * (Discount-Factor $Rate 10)
    }
    $Unfloored = $PV + $ExcessAssets
    $Equity = if ($Unfloored -gt 0) { $Unfloored } else { [decimal]0 }
    return $Equity / $Shares
}

$Cases = @{
    A = [pscustomobject]@{ Owner=[decimal[]]@(9015.9,10554.2,11890.5,12858.2,13177.5,14303.2,14963.3,15330.2,16589.7,17404.5); Terminal=[decimal]16816.4; Growth=[decimal]0.03 }
    B = [pscustomobject]@{ Owner=[decimal[]]@(8800.0,9471.6,10034.4,10455.2,10843.4,11085.5,11260.2,11353.5,11444.1,11594.7); Terminal=[decimal]10885.6; Growth=[decimal]0.0275 }
    C = [pscustomobject]@{ Owner=[decimal[]]@(7891.4,8330.8,8620.3,8783.3,8985.1,9099.8,9246.0,9334.3,9423.5,9476.5); Terminal=[decimal]9121.5; Growth=[decimal]0.025 }
    D = [pscustomobject]@{ Owner=[decimal[]]@(6949.4,6012.2,4905.7,3907.9,3484.0,3015.6,2699.4,2525.3,2436.5,2343.0); Terminal=[decimal]2193.3; Growth=[decimal]0.01 }
    E = [pscustomobject]@{ Owner=[decimal[]]@(5011.5,-5724.5,-10794.4,0,0,0,0,0,0,0); Terminal=[decimal]0; Growth=[decimal]0 }
}

Write-Output "TEST|2+3=$Known"
$WeightedRun = [decimal]0
$WeightedOutsideRate = [decimal]0
foreach ($ID in @('A','B','C','D','E')) {
    $Case = $Cases[$ID]
    $RunValue = Value-Case $Case.Owner $Case.Terminal $Case.Growth $RunRate
    $OutsideRateValue = Value-Case $Case.Owner $Case.Terminal $Case.Growth $OutsideRate
    $WeightedRun = $WeightedRun + $RunValue * $Probabilities[$ID]
    $WeightedOutsideRate = $WeightedOutsideRate + $OutsideRateValue * $Probabilities[$ID]
    Write-Output "RATE_BRIDGE|$ID|Run=$RunValue|OutsideRate=$OutsideRateValue|Effect=$($OutsideRateValue-$RunValue)"
}
Write-Output "RATE_BRIDGE_WEIGHTED|Run=$WeightedRun|OutsideRate=$WeightedOutsideRate|Effect=$($WeightedOutsideRate-$WeightedRun)"

# Trefis uses FCFF and an enterprise-value-to-equity bridge. Isolate that
# convention at the run's 9.18% rate: add after-tax interest to owner cash,
# then subtract debt once. All other schedules and excess assets are held.
$WeightedFCFFConvention = [decimal]0
foreach ($ID in @('A','B','C','D','E')) {
    $Case = $Cases[$ID]
    $FCFF = [decimal[]]@()
    0..9 | ForEach-Object {
        $TaxRate = if ($_ -le 2) { [decimal]0.225 } else { [decimal]0.23 }
        $AfterTaxInterest = if ($Case.Owner[$_] -eq 0) { [decimal]0 } else { [decimal]264 * ([decimal]1 - $TaxRate) }
        $FCFF += $Case.Owner[$_] + $AfterTaxInterest
    }
    $TerminalFCFF = if ($Case.Terminal -eq 0) { [decimal]0 } else { $Case.Terminal + [decimal]264 * ([decimal]1 - [decimal]0.23) }
    $PV = [decimal]0
    0..9 | ForEach-Object { $PV = $PV + $FCFF[$_] * (Discount-Factor $RunRate ($_ + 1)) }
    if ($TerminalFCFF -ne 0) { $PV = $PV + ($TerminalFCFF / ($RunRate - $Case.Growth)) * (Discount-Factor $RunRate 10) }
    $Unfloored = $PV + $ExcessAssets - $Debt
    $Equity = if ($Unfloored -gt 0) { $Unfloored } else { [decimal]0 }
    $Value = $Equity / $Shares
    $RunValue = Value-Case $Case.Owner $Case.Terminal $Case.Growth $RunRate
    $WeightedFCFFConvention = $WeightedFCFFConvention + $Value * $Probabilities[$ID]
    Write-Output "FCFF_BRIDGE|$ID|Run=$RunValue|FCFFConvention=$Value|Effect=$($Value-$RunValue)"
}
Write-Output "FCFF_BRIDGE_WEIGHTED|Run=$WeightedRun|FCFFConvention=$WeightedFCFFConvention|Effect=$($WeightedFCFFConvention-$WeightedRun)"

# Period-one and period-two schedule inputs are the displayed model figures.
# Consensus is GAAP and fiscal-November, from MarketScreener's 2026-10-28 table.
$Forecast = @{
    A = [pscustomobject]@{ P1Revenue=[decimal]29200; P1NI=[decimal]7715.9; P2Revenue=[decimal]32920; P2NI=[decimal]8980.1 }
    B = [pscustomobject]@{ P1Revenue=[decimal]28550; P1NI=[decimal]7650.2; P2Revenue=[decimal]30992; P2NI=[decimal]8322.1 }
    C = [pscustomobject]@{ P1Revenue=[decimal]28000; P1NI=[decimal]7173.4; P2Revenue=[decimal]29685; P2NI=[decimal]7502.4 }
    D = [pscustomobject]@{ P1Revenue=[decimal]26700; P1NI=[decimal]6417.0; P2Revenue=[decimal]27041; P2NI=[decimal]5872.9 }
    E = [pscustomobject]@{ P1Revenue=[decimal]26800; P1NI=[decimal]4987.9; P2Revenue=[decimal]20100; P2NI=[decimal]-2274.0 }
}

$P1Revenue = [decimal]0; $P1NI = [decimal]0; $P2Revenue = [decimal]0; $P2NI = [decimal]0
foreach ($ID in @('A','B','C','D','E')) {
    $P = $Probabilities[$ID]; $F = $Forecast[$ID]
    $P1Revenue = $P1Revenue + $F.P1Revenue * $P
    $P1NI = $P1NI + $F.P1NI * $P
    $P2Revenue = $P2Revenue + $F.P2Revenue * $P
    $P2NI = $P2NI + $F.P2NI * $P
}
$P1EPS = $P1NI / $Shares
$P2EPS = $P2NI / $Shares
$Consensus = [pscustomobject]@{ P1Revenue=[decimal]29038; P1NI=[decimal]8287; P1EPS=[decimal]21.43; P2Revenue=[decimal]31534; P2NI=[decimal]9186; P2EPS=[decimal]24.37 }
Write-Output "CONSENSUS|P1|ModelRevenue=$P1Revenue|ConsensusRevenue=$($Consensus.P1Revenue)|RevenueDiff=$($P1Revenue-$Consensus.P1Revenue)|ModelNI=$P1NI|ConsensusNI=$($Consensus.P1NI)|NIDiff=$($P1NI-$Consensus.P1NI)|ModelEPS=$P1EPS|ConsensusEPS=$($Consensus.P1EPS)|EPSDiff=$($P1EPS-$Consensus.P1EPS)"
Write-Output "CONSENSUS|P2|ModelRevenue=$P2Revenue|ConsensusRevenue=$($Consensus.P2Revenue)|RevenueDiff=$($P2Revenue-$Consensus.P2Revenue)|ModelNI=$P2NI|ConsensusNI=$($Consensus.P2NI)|NIDiff=$($P2NI-$Consensus.P2NI)|ModelEPS=$P2EPS|ConsensusEPS=$($Consensus.P2EPS)|EPSDiff=$($P2EPS-$Consensus.P2EPS)"

# Align the November/December fiscal-year consensus to the model's October 29
# period ends by straight-line interpolation. FY2027 is Adobe's 53-week year:
# P1 is 336/371 of FY26-to-FY27; P2 is 331/364 of FY27-to-FY28.
$FY26 = [pscustomobject]@{ Revenue=[decimal]26607; NI=[decimal]7283; EPS=[decimal]18.24 }
$FY27 = [pscustomobject]@{ Revenue=[decimal]29038; NI=[decimal]8287; EPS=[decimal]21.43 }
$FY28 = [pscustomobject]@{ Revenue=[decimal]31534; NI=[decimal]9186; EPS=[decimal]24.37 }
$P1Fraction = [decimal]336 / [decimal]371
$P2Fraction = [decimal]331 / [decimal]364
$AlignedP1Revenue = $FY26.Revenue + ($FY27.Revenue - $FY26.Revenue) * $P1Fraction
$AlignedP1NI = $FY26.NI + ($FY27.NI - $FY26.NI) * $P1Fraction
$AlignedP1EPS = $FY26.EPS + ($FY27.EPS - $FY26.EPS) * $P1Fraction
$AlignedP2Revenue = $FY27.Revenue + ($FY28.Revenue - $FY27.Revenue) * $P2Fraction
$AlignedP2NI = $FY27.NI + ($FY28.NI - $FY27.NI) * $P2Fraction
$AlignedP2EPS = $FY27.EPS + ($FY28.EPS - $FY27.EPS) * $P2Fraction
Write-Output "ALIGNED_CONSENSUS|P1|Fraction=$P1Fraction|Revenue=$AlignedP1Revenue|RevenueDiff=$($P1Revenue-$AlignedP1Revenue)|NI=$AlignedP1NI|NIDiff=$($P1NI-$AlignedP1NI)|EPS=$AlignedP1EPS|EPSDiff=$($P1EPS-$AlignedP1EPS)"
Write-Output "ALIGNED_CONSENSUS|P2|Fraction=$P2Fraction|Revenue=$AlignedP2Revenue|RevenueDiff=$($P2Revenue-$AlignedP2Revenue)|NI=$AlignedP2NI|NIDiff=$($P2NI-$AlignedP2NI)|EPS=$AlignedP2EPS|EPSDiff=$($P2EPS-$AlignedP2EPS)"

$Morningstar = [decimal]344
$Trefis = [decimal]330.57
Write-Output "OUTSIDE_VALUE|Morningstar=$Morningstar|Difference=$($Morningstar-$WeightedRun)"
Write-Output "OUTSIDE_VALUE|Trefis=$Trefis|Difference=$($Trefis-$WeightedRun)"
Write-Output "PROBABILITY|$($Probabilities.A+$Probabilities.B+$Probabilities.C+$Probabilities.D+$Probabilities.E)"
