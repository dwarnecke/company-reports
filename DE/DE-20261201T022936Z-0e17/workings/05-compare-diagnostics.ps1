$ErrorActionPreference = 'Stop'

# Import Refute's inputs and functions without running its outcome report.
. (Join-Path $PSScriptRoot '04-refute-audit.ps1') -LoadDefinitions | Out-Null

# Cash working capital in USD millions and the regulatory probability reallocation.
$inventoryReserve = [decimal]300
$probabilityTransfer = [decimal]0.05
$consensus = @{
    Sales=[decimal[]]@(44082,48194); Income=[decimal[]]@(5203,6778)
    FirstQuarterSales=[decimal[]]@(8521,9380)
    FirstQuarterIncome=[decimal[]]@(801.5,899)
}
# Simply Wall St fiscal growth rates are used only for the unreported FY2029 Q1.
$nextSalesGrowth = [decimal]52400 / 48100
$nextIncomeGrowth = [decimal]8300 / 6700

$simplyRate = [decimal]0.0927
$simplyGrowth = [decimal]0.0391
$simplyShares = [decimal]269.6
$slateRate = [decimal]0.0494 + [decimal]0.05
$pennyPE = [decimal]18.0
$pennyPFCF = [decimal]25
$pennyDividendPayout = [decimal]6.48 / [decimal]17.95
$aardvarkEarlyMultiple = [decimal]26
$aardvarkCycleMultiple = [decimal]21.5
$midCyclePeriod = 6
$institutionalFadeYears = 10

Assert-Equal ([decimal]::Round(([decimal]100 / [decimal]1.1 / [decimal]1.1),4)) 82.6446 'Known PV'
Assert-Equal ([decimal]100 + ([decimal]50 - 30) * [decimal]0.2 + [decimal]16) 120 'Known gap split'

$oldProbability = @{ F=$distressProbability }
$newProbability = @{ F=$distressProbability }
$refuted = @{}
$corrected = @{}
$refuteWeighted = [decimal]0
$inventoryWeighted = [decimal]0
$adjustedWeighted = [decimal]0

foreach ($id in $cases.Keys) {
    $oldProbability[$id] = [decimal]$cases[$id].Probability
    $newProbability[$id] = $oldProbability[$id]
    $refuted[$id] = Build-MidCase $id $discountRate $true $true 'Base'
    $corrected[$id] = Build-MidCase $id $discountRate $true $true 'Base' $inventoryReserve
}
$newProbability.A -= $probabilityTransfer
$newProbability.C += $probabilityTransfer
$total = $distressProbability
foreach ($id in $cases.Keys) {
    $total += $newProbability[$id]
    $refuteWeighted += $oldProbability[$id] * $refuted[$id].Value
    $inventoryWeighted += $oldProbability[$id] * $corrected[$id].Value
    $adjustedWeighted += $newProbability[$id] * $corrected[$id].Value
    $lo = Build-MidCase $id ($discountRate-[decimal]0.01) $true $true 'Base' $inventoryReserve
    $hi = Build-MidCase $id ($discountRate+[decimal]0.01) $true $true 'Base' $inventoryReserve
    $noBorrow = Build-MidCase $id $discountRate $true $true 'NoBorrow' $inventoryReserve
    $freeze = Build-MidCase $id $discountRate $true $true 'Hold' $inventoryReserve
    '{0} p={1:F2} -> {2:F2}; per share={3:F9} -> {4:F9}; low/high/no borrow/freeze={5:F6}/{6:F6}/{7:F6}/{8:F6}' -f $id,$oldProbability[$id],$newProbability[$id],$refuted[$id].Value,$corrected[$id].Value,$lo.Value,$hi.Value,$noBorrow.Value,$freeze.Value
}
Assert-Equal $total 1 'Revised probabilities'
Assert-Equal ([decimal]::Round($refuteWeighted,8)) ([decimal]297.90562410) 'Refute baseline'
'Weighted refute={0:F9}; inventory only={1:F9}; adjusted={2:F9}; inventory effect={3:F9}; probability effect={4:F9}' -f $refuteWeighted,$inventoryWeighted,$adjustedWeighted,($inventoryWeighted-$refuteWeighted),($adjustedWeighted-$inventoryWeighted)

function Write-ConsensusRow([int]$period, [string]$label, [decimal]$equipment, [decimal]$revenue, [decimal]$income) {
    'P{0} {1}: equipment={2:F4}; total or proxy={3:F4}; NI={4:F4}; EPS={5:F6}' -f $period,$label,$equipment,$revenue,$income,($income/$shares)
}

$outsideQ1Sales = @($consensus.FirstQuarterSales[0],$consensus.FirstQuarterSales[1],($consensus.FirstQuarterSales[1]*$nextSalesGrowth))
$outsideQ1Income = @($consensus.FirstQuarterIncome[0],$consensus.FirstQuarterIncome[1],($consensus.FirstQuarterIncome[1]*$nextIncomeGrowth))
'FY29 Q1 proxies net sales={0:F4}, net income={1:F4}' -f $outsideQ1Sales[2],$outsideQ1Income[2]
foreach ($i in 0..1) {
    $period = $i+1
    $cutoffYear = $asOf.Year + $i
    $stubRemove = [decimal]$stubLength[$cutoffYear] / 91
    $stubAdd = [decimal]$stubLength[$cutoffYear+1] / 91
    $outsideEquipment = $consensus.Sales[$i] - $outsideQ1Sales[$i]*$stubRemove + $outsideQ1Sales[$period]*$stubAdd
    $outsideIncome = $consensus.Income[$i] - $outsideQ1Income[$i]*$stubRemove + $outsideQ1Income[$period]*$stubAdd
    $a = $corrected.A.Schedule[$i]
    $totalProxy = $outsideEquipment + $a.Revenue - $a.Equipment
    Write-ConsensusRow $period 'Consensus' $outsideEquipment $totalProxy $outsideIncome
    Write-ConsensusRow $period 'Dealer Continuity (refute)' $refuted.A.Schedule[$i].Equipment $refuted.A.Schedule[$i].Revenue $refuted.A.Schedule[$i].NI
    Write-ConsensusRow $period 'Dealer Continuity (corrected)' $a.Equipment $a.Revenue $a.NI
    foreach ($series in @('Refute','Corrected')) {
        $scenarios = $refuted
        $probability = $oldProbability
        if ($series -eq 'Corrected') { $scenarios=$corrected; $probability=$newProbability }
        $weightedIncome = $weightedSales = $weightedEquipment = [decimal]0
        foreach ($id in $cases.Keys) {
            $row = $scenarios[$id].Schedule[$i]
            $weightedIncome += $probability[$id] * $row.NI
            $weightedEquipment += $probability[$id] * $row.Equipment
            $weightedSales += $probability[$id] * $row.Revenue
        }
        Write-ConsensusRow $period "Weighted ($series)" $weightedEquipment $weightedSales $weightedIncome
    }
    $gap = $outsideIncome - $a.NI
    $scale = ($totalProxy-$a.Revenue) * $a.NI / $a.Revenue
    $residual = $gap - $scale
    Assert-Equal ($scale+$residual) $gap "P$period gap"
    'P{0} gap={1:F4}; scale={2:F4}; basis plus margin={3:F4}' -f $period,$gap,$scale,$residual
}
'Reserve anchor, half week of FY26 consolidated cost of sales={0:F4}' -f ([decimal]30328/52/2)
'P1 A working investment and net borrowing changes={0:F4}/{1:F4}; P2 A income change={2:F4}' -f ($corrected.A.Schedule[0].WCInv-$refuted.A.Schedule[0].WCInv),($corrected.A.Schedule[0].Borrow-$refuted.A.Schedule[0].Borrow),($corrected.A.Schedule[1].NI-$refuted.A.Schedule[1].NI)
'Illustrative after-tax income on excess cash at the model proxy rate={0:F4}; FY25 historical non-service pension income taxed at model rate={1:F4}' -f ($excessEquity*$historicalExcessInterestRate*(1-$taxRate)),([decimal]422*(1-$taxRate))

# Outside methods are diagnostic transforms of the Refute schedules only.
function Get-BridgeValue([string]$method) {
    $weighted = [decimal]0
    foreach ($id in $cases.Keys) {
        $model = $refuted[$id]
        $last = $model.Schedule[-1]
        $rate = $discountRate
        $growth = $model.G
        $denominator = $shares
        $startingAssets = $excessEquity
        $firmCashFlow = $method -in @('FirmCash','InstitutionalFade','SlateFirm','SlateReturn')
        $aardvarkMultiple = $method -in @('AardvarkEarly','AardvarkCombined')
        $pennyDividend = $method -in @('PennyDividends','PennyAssets')
        if ($method -in @('SlateRate','SlateFirm','SlateReturn')) { $rate = $slateRate }
        if ($method -in @('SimplyRate','SimplyShares','SimplyGrowth','SimplyTerminal','SimplyAssets')) { $rate = $simplyRate }
        if ($method -in @('SimplyShares','SimplyGrowth','SimplyTerminal','SimplyAssets')) { $denominator = $simplyShares }
        if ($method -in @('SimplyGrowth','SimplyTerminal','SimplyAssets')) { $growth = $simplyGrowth }
        if ($method -in @('SimplyAssets','PennyAssets')) { $startingAssets = 0 }
        if ($firmCashFlow) { $startingAssets -= $filedDebt }

        $discount = [decimal]1
        $presentValue = $startingAssets
        foreach ($row in $model.Schedule) {
            $discount *= 1 + $rate
            $cashFlow = $row.Cash
            if ($firmCashFlow) { $cashFlow = $row.Op * (1-$taxRate) - $row.NInv }
            if ($pennyDividend) { $cashFlow = $row.NI * $pennyDividendPayout }
            $presentValue += $cashFlow / $discount
        }

        if ($method -eq 'InstitutionalFade') {
            $profit = $last.Op * (1-$taxRate)
            foreach ($year in 1..$institutionalFadeYears) {
                $profit *= 1 + $growth
                $discount *= 1 + $rate
                $returnThisYear = $rate + ($model.R-$rate)*(1-[decimal]$year/$institutionalFadeYears)
                $presentValue += ($profit - $profit*$growth/$returnThisYear)/$discount
            }
            $nextProfit = $profit * (1+$growth)
            $presentValue += ($nextProfit-$nextProfit*$growth/$rate)/($rate-$growth)/$discount
        }
        elseif ($method -in @('PennyPE','PennyTwoLegs','PennyDividends','PennyAssets')) {
            $exitValue = $last.NI * $pennyPE
            if ($method -ne 'PennyPE') {
                $cashExit = $last.Cash * $pennyPFCF
                $exitValue = ($exitValue + $cashExit)/2
            }
            $presentValue += $exitValue / $discount
        }
        else {
            $terminalProfit = $last.Op * (1-$taxRate) * (1+$growth)
            $terminalInvestment = $terminalProfit * $growth / $model.R
            $finalInterest = $last.Debt * [decimal]$debtRates[-1] / 100
            $terminalCash = $terminalProfit - $finalInterest*(1-$taxRate) - $economicNci - $terminalInvestment*(1-$gearing)
            if ($firmCashFlow) { $terminalCash = $terminalProfit - $terminalInvestment }
            if ($method -eq 'SlateReturn') { $terminalCash = $terminalProfit - $terminalProfit*$growth/$rate }
            if ($method -in @('SimplyTerminal','SimplyAssets')) { $terminalCash = $last.Cash * (1+$growth) }
            $presentValue += $terminalCash/($rate-$growth)/$discount
        }

        if ($aardvarkMultiple) {
            $earlyEquity = $model.Schedule[0].NI * $aardvarkEarlyMultiple
            $presentValue = $earlyEquity
            if ($method -eq 'AardvarkCombined') {
                $cycleEquity = $model.Schedule[$midCyclePeriod-1].NI * $aardvarkCycleMultiple
                $presentValue = ($earlyEquity + $cycleEquity)/2
            }
        }
        $weighted += $oldProbability[$id] * [math]::Max([decimal]0,($presentValue/$denominator))
    }
    $weighted
}

Assert-Equal (Get-BridgeValue 'Refute') $refuteWeighted 'Bridge starting point'
$bridges = @(
    @('FirmCash','InstitutionalFade'),
    @('SimplyRate','SimplyShares','SimplyGrowth','SimplyTerminal','SimplyAssets'),
    @('SlateRate','SlateFirm','SlateReturn'),
    @('AardvarkEarly','AardvarkCombined'),
    @('PennyPE','PennyTwoLegs','PennyDividends','PennyAssets')
)
foreach ($chain in $bridges) {
    $previousValue = $refuteWeighted
    foreach ($method in $chain) {
        $value = Get-BridgeValue $method
        '{0}: value={1:F7}; marginal effect={2:+0.0000000;-0.0000000}' -f $method,$value,($value-$previousValue)
        $previousValue = $value
    }
}
$lastWeightedCash = [decimal]0
foreach ($id in $cases.Keys) { $lastWeightedCash += $oldProbability[$id] * $refuted[$id].Schedule[-1].Cash }
'Weighted P10 owner cash on the unchanged bridge inputs={0:F3}' -f $lastWeightedCash
