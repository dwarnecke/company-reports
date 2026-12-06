# FICO stage 05 comparison calculations.
# Valuation date: 2026-11-15. Units: USD millions except shares, ratios and per-share values.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

# Reuse the corrected Refute-stage engine and capture its report output. This leaves its
# decimal parser, outcome definitions, corrected schedules and valuation functions in scope.
$priorStageOutput = . (Join-Path $PSScriptRoot '04-refute-recompute.ps1')

# Required decimal-arithmetic control.
$decimalTest = [decimal]1.10 * [decimal]1.10
if ($decimalTest -ne [decimal]1.21) { throw "Decimal arithmetic test failed: $decimalTest" }

# Comparison inputs. LSEG figures are fiscal-year means from FICO's investor-relations
# stock-information page as retrieved on 2026-11-15. Revenue is USD millions and EPS is GAAP.
$consensus = @(
    [pscustomobject]@{ FiscalYear = 2027; Revenue = D '2592.27'; GaapEps = D '38.54' },
    [pscustomobject]@{ FiscalYear = 2028; Revenue = D '2771.21'; GaapEps = D '41.28' },
    [pscustomobject]@{ FiscalYear = 2029; Revenue = D '2935.53'; GaapEps = D '45.44' }
)
$fyWeightCurrent = (D '10.5') / (D '12')
$fyWeightNext = (D '1.5') / (D '12')
$o5Probability = D '.01'
$o5P1Revenue = D '1794.773'; $o5P1NetIncome = D '49.172'
$o5P2Revenue = D '1231.769'; $o5P2NetIncome = D '-385.731'

# Outside-method inputs disclosed by The Fair Value Journal (Q3 2026 valuation).
$fvjStartingRate = D '.0978'
$fvjTerminalGrowth = D '.0498'
$fvjTerminalRonic = D '.20'
$fvjShares = D '21.6'
$fvjPublishedDcf = D '630.51'
$morningstarPublishedFairValue = D '1140'

function Get-InterpolatedConsensus {
    param([int]$FirstIndex)
    $revenue = $consensus[$FirstIndex].Revenue * $fyWeightCurrent + $consensus[$FirstIndex + 1].Revenue * $fyWeightNext
    $eps = $consensus[$FirstIndex].GaapEps * $fyWeightCurrent + $consensus[$FirstIndex + 1].GaapEps * $fyWeightNext
    $netIncome = $eps * $shares
    [pscustomobject]@{ Revenue = $revenue; NetIncome = $netIncome; Eps = $eps }
}

function Get-WeightedModelPeriod {
    param([int]$RowIndex,[decimal]$O5Revenue,[decimal]$O5NetIncome)
    $revenue = $o5Probability * $O5Revenue
    $netIncome = $o5Probability * $O5NetIncome
    foreach ($o in $outcomes) {
        $revenue += $o.Probability * $corrected[$o.Id].Rows[$RowIndex].Revenue
        $netIncome += $o.Probability * $corrected[$o.Id].Rows[$RowIndex].NetIncome
    }
    [pscustomobject]@{ Revenue = $revenue; NetIncome = $netIncome; Eps = $netIncome / $shares }
}

$consensusP1 = Get-InterpolatedConsensus 0
$consensusP2 = Get-InterpolatedConsensus 1
$weightedP1 = Get-WeightedModelPeriod 0 $o5P1Revenue $o5P1NetIncome
$weightedP2 = Get-WeightedModelPeriod 1 $o5P2Revenue $o5P2NetIncome
$o2P1 = $corrected['O2'].Rows[0]
$o2P2 = $corrected['O2'].Rows[1]

function Get-Gap {
    param($ConsensusPeriod,$OutcomeRow)
    $gap = $ConsensusPeriod.NetIncome - $OutcomeRow.NetIncome
    $outcomeNetMargin = $OutcomeRow.NetIncome / $OutcomeRow.Revenue
    $scale = ($ConsensusPeriod.Revenue - $OutcomeRow.Revenue) * $outcomeNetMargin
    $residual = $gap - $scale
    [pscustomobject]@{ Gap = $gap; Scale = $scale; Residual = $residual; OutcomeNetMargin = $outcomeNetMargin }
}

$gapP1 = Get-Gap $consensusP1 $o2P1
$gapP2 = Get-Gap $consensusP2 $o2P2

# Diagnostic 1: substitute the outside DCF's starting 9.78% rate for the policy rate,
# holding the corrected model's FCFE cash flows and every other input fixed.
$policyRate = $r
$r = $fvjStartingRate
$fvjRateSet = Get-Set $debtBook $icR3 'NetCorrect'
$r = $policyRate

# Diagnostic 2: substitute the outside DCF's 4.98% terminal growth for each operating
# outcome, holding its ten explicit periods and all other assumptions fixed.
$fvjGrowthSet = @{}
foreach ($o in $outcomes) {
    $growthOutcome = New-Outcome $o.Id $o.Name $o.Probability $o.ScoresGrowth $o.SoftwareGrowth $o.Margin $o.Da $o.Capex $o.Wc $o.Other $fvjTerminalGrowth
    $fvjGrowthSet[$o.Id] = Get-Scenario $growthOutcome $debtBook $icR3 'NetCorrect'
}
$fvjGrowthSet['O5'] = [pscustomobject]@{ PerShare = D '0' }

# Diagnostic 3: set terminal return on new capital to the outside DCF's 20%.
# Reinvestment becomes terminal NOPAT * g / RONIC. Net borrowing remains the policy
# share of investment, capped by the already modeled terminal covenant capacity.
$discountFactor10 = D '1'
1..10 | ForEach-Object { $discountFactor10 = $discountFactor10 * (D '1' + $policyRate) }
$fvjRonicSet = @{}
foreach ($o in $outcomes) {
    $x = $corrected[$o.Id]
    $terminalNetIncome = $x.TerminalOwnerCash + $x.TerminalInvestment - $x.TerminalBorrowing
    $newInvestment = $x.TerminalNopat * $o.G / $fvjTerminalRonic
    $openingCovenantDebt = $x.TerminalOpeningDebt + ($covenantDebt - $debtBook)
    $terminalCapacity = (D '3.5') * ($x.TerminalOpIncome + $x.TerminalDA) * $x.CovenantFactor + $minimumOperatingCash + $marketableSecurities
    $capacityChange = $terminalCapacity - $openingCovenantDebt
    $desiredBorrowing = $x.FinancingShare * $newInvestment
    $newBorrowing = if ($desiredBorrowing -lt $capacityChange) { $desiredBorrowing } else { $capacityChange }
    $newTerminalOwnerCash = $terminalNetIncome - $newInvestment + $newBorrowing
    $newTerminalValue = $newTerminalOwnerCash / ($policyRate - $o.G)
    $newEquityValue = $x.PVFlows + $newTerminalValue / $discountFactor10 + $excessAssets
    $fvjRonicSet[$o.Id] = [pscustomobject]@{
        PerShare = $newEquityValue / $shares
        NewInvestment = $newInvestment
        NewBorrowing = $newBorrowing
        NewTerminalOwnerCash = $newTerminalOwnerCash
    }
}
$fvjRonicSet['O5'] = [pscustomobject]@{ PerShare = D '0' }

$centralWeighted = Weighted $corrected
$rateWeighted = Weighted $fvjRateSet
$growthWeighted = Weighted $fvjGrowthSet
$ronicWeighted = Weighted $fvjRonicSet
$shareRebasedWeighted = $centralWeighted * $shares / $fvjShares
$noBorrowWeighted = Weighted $correctedNoBorrow

Write-Output ("Decimal test {0:N2}; probability-weighted corrected value {1:N6}; shares {2:N6}" -f $decimalTest,$centralWeighted,$shares)
Write-Output ("Consensus interpolation weights: current FY {0:N9}; next FY {1:N9}; sum {2:N9}" -f $fyWeightCurrent,$fyWeightNext,($fyWeightCurrent+$fyWeightNext))
foreach ($p in @(
    [pscustomobject]@{Name='P1 consensus';Data=$consensusP1},
    [pscustomobject]@{Name='P1 weighted model';Data=$weightedP1},
    [pscustomobject]@{Name='P1 O2';Data=[pscustomobject]@{Revenue=$o2P1.Revenue;NetIncome=$o2P1.NetIncome;Eps=$o2P1.NetIncome/$shares}},
    [pscustomobject]@{Name='P2 consensus';Data=$consensusP2},
    [pscustomobject]@{Name='P2 weighted model';Data=$weightedP2},
    [pscustomobject]@{Name='P2 O2';Data=[pscustomobject]@{Revenue=$o2P2.Revenue;NetIncome=$o2P2.NetIncome;Eps=$o2P2.NetIncome/$shares}}
)) {
    Write-Output ("{0}: revenue {1:N6}; net income {2:N6}; EPS {3:N6}" -f $p.Name,$p.Data.Revenue,$p.Data.NetIncome,$p.Data.Eps)
}
Write-Output ("P1 gap consensus minus O2 {0:N6}; scale {1:N6}; residual margin plus unquantified basis {2:N6}; O2 net margin {3:P6}" -f $gapP1.Gap,$gapP1.Scale,$gapP1.Residual,$gapP1.OutcomeNetMargin)
Write-Output ("P2 gap consensus minus O2 {0:N6}; scale {1:N6}; residual margin plus unquantified basis {2:N6}; O2 net margin {3:P6}" -f $gapP2.Gap,$gapP2.Scale,$gapP2.Residual,$gapP2.OutcomeNetMargin)
Write-Output ("FVJ diagnostic: starting rate 9.78% weighted {0:N6}; effect {1:N6}" -f $rateWeighted,($rateWeighted-$centralWeighted))
Write-Output ("FVJ diagnostic: terminal growth 4.98% weighted {0:N6}; effect {1:N6}" -f $growthWeighted,($growthWeighted-$centralWeighted))
Write-Output ("FVJ diagnostic: terminal RONIC 20% weighted {0:N6}; effect {1:N6}" -f $ronicWeighted,($ronicWeighted-$centralWeighted))
Write-Output ("FVJ diagnostic: shares 21.6m weighted {0:N6}; effect {1:N6}" -f $shareRebasedWeighted,($shareRebasedWeighted-$centralWeighted))
Write-Output ("Published outside-value gaps versus corrected weighted value: FVJ DCF {0:N6}; Morningstar fair value {1:N6}" -f ($fvjPublishedDcf-$centralWeighted),($morningstarPublishedFairValue-$centralWeighted))
Write-Output ("Diagnostic only: zero net borrowing weighted {0:N6}; effect {1:N6}" -f $noBorrowWeighted,($noBorrowWeighted-$centralWeighted))
foreach ($id in @('O1','O2','O3','O4','O5')) {
    Write-Output ("{0}: central {1:N6}; rate effect {2:N6}; growth effect {3:N6}; RONIC effect {4:N6}; share effect {5:N6}" -f $id,$corrected[$id].PerShare,($fvjRateSet[$id].PerShare-$corrected[$id].PerShare),($fvjGrowthSet[$id].PerShare-$corrected[$id].PerShare),($fvjRonicSet[$id].PerShare-$corrected[$id].PerShare),($corrected[$id].PerShare*$shares/$fvjShares-$corrected[$id].PerShare))
}
