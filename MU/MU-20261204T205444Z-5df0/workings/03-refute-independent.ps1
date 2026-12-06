param(
    [decimal]$VerifiedYield = 0.0508d,
    [decimal]$Shares = 1.148748958d,
    [switch]$Plant,
    [switch]$TaxTiming,
    [switch]$RestrictedStake,
    [switch]$Publish
)
$ErrorActionPreference = 'Stop'
Set-StrictMode -Version Latest

# Use the original driver inputs only. This script never imports the original engine or valuation results.
. (Join-Path $PSScriptRoot '02-model-inputs.ps1')
$pricing = 0.96d
$premium = 2.75d
$nominalGrowth = 0.035d
$requiredReturn = $VerifiedYield + 0.0462d
$openingFileEquity = 138.378d
$openingBorrowings = 5.179d
$openingDeposits = 12.895d
$reportedLiquidity = 73.453d
$privateCarrying = 1.300d
$operatingCash = 6d
$excludedForeignCash = 5.120d
$payout = 0.15d * $shareCount
$idleAssets = 15d
$plantToAccounting = 0d
$stubPriorTax = 2d
$paymentSchedule = @(3.5d,3d,1.32d)
$stakeValue = 0d
if ($Plant) {
    $idleAssets = 11.424d + 6.120d
    $plantToAccounting = 8.618d - 0.420d
}
if ($TaxTiming) {
    $stubPriorTax = 0d
    $paymentSchedule = @(0d,9.03d,(9.820d - 9.03d))
}
if ($RestrictedStake) { $stakeValue = (0.0392d + 0.001d) * 0.50d }
$startingNetPlant = 63.310d - 8.618d
$startingWorkingCapital = 36.197d + 10.372d + 1.067d - (22.605d - 8.618d) - 4.386d
$otherOperating = 10.339d - 1.300d + 1.150d - (11.659d + 0.786d)
$investmentBase = $startingWorkingCapital + $startingNetPlant + $otherOperating + $operatingCash
$debtFraction = $openingBorrowings / $investmentBase
$stubEbit = 61.5d * 0.8595d - 2.310d
$stubNi = ($stubEbit - $openingBorrowings * 0.0525d / 4d) * 0.85d
$stubCash = $stubNi + 2.9d - 11.5d - 4d - $stubPriorTax - $payout - 0.001d
$excess = $reportedLiquidity + $stubCash - $operatingCash - $excludedForeignCash + 0.650d + $stakeValue
if ($openingFileEquity + $openingBorrowings + $openingDeposits - $reportedLiquidity - $privateCarrying + $operatingCash -ne $investmentBase) {
    throw 'Filed operating capital does not reconcile.'
}
if ((10d / (1.1d * 1.1d)) -ne 8.264462809917355371900826446d) { throw 'Discount check failed.' }

$firstDramBits = 0d
$firstDramRevenue = 0d
$firstNandBits = 0d
$firstNandRevenue = 0d
$p1Capex = 0d
foreach ($q in $firstPeriodQuarters) {
    $firstDramBits += $q.Dram
    $firstDramRevenue += $q.Dram * $q.DramPrice
    $firstNandBits += $q.Nand
    $firstNandRevenue += $q.Nand * $q.NandPrice
    $p1Capex += $q.Capex
}

function Get-OperatingPath([string]$id, [decimal]$discountRate, [bool]$freeze, [bool]$zeroNewDebt) {
    $metadata = $cases[$id]
    if ($id -eq 'F') {
        $assetRecovery = 13d + 10d * 0.5d + 6d * 0.35d + 75d * 0.15d + 1d
        $claims = 16d + 9d + 8d + 4d + 8d
        $divider = 1d
        foreach ($year in 1..4) { $divider *= 1d + $discountRate }
        $residual = ($assetRecovery - $claims) / $divider
        return [pscustomobject]@{ ID=$id; Name=$metadata.Name; Probability=$metadata.Probability; Equity=$residual; PerShare=[Math]::Max(0d,$residual) / $Shares; Rows=@() }
    }

    $plant = $startingNetPlant + 11.5d - 2.9d
    $building = $idleAssets + 3.5d
    $working = $startingWorkingCapital + 4d
    $other = $otherOperating + $stubPriorTax
    $cash = $operatingCash
    $debt = $openingBorrowings
    $deposits = $openingDeposits
    $capital = $plant + $working + $other + $cash
    $bookEquity = $capital - $debt - $deposits
    $loanRate = $debtFraction
    if ($zeroNewDebt) { $loanRate = 0d }
    $netPresent = 0d
    $discountFactor = 1d
    $lossTaxAsset = 0d
    $slidingRows = [Collections.Generic.List[object]]::new()

    foreach ($year in 1..$metadata.Term) {
        $j = $year - 1
        $k = [Math]::Min(9,$j)
        $dramUnits = $dramMarket[$j]
        if ($id -eq 'C') { $dramUnits = $dramMarketC[$j] }
        $nandUnits = $nandMarket[$j]
        $baseDram = $dramConvPrice[$j]
        $baseFlash = $nandBasePrice[$j]
        if ($year -eq 1) {
            $dramUnits = $firstDramBits
            $nandUnits = $firstNandBits
            $baseDram = $firstDramRevenue / $firstDramBits
            $baseFlash = $firstNandRevenue / $firstNandBits
        }
        $px = $baseDram * $caseDramPrice[$id][$k]
        if ($year -ge 5) { $px *= $pricing }
        $load = $fabLoad[$j]
        $scale = 1d
        $qualification = 0d
        if ($id -eq 'B' -and $year -ge 3) { $scale = 1.08d; $qualification = 0.025d }
        if ($id -eq 'C' -and $year -ge 3) { $scale = 0.88d; $load -= 0.04d }
        if ($id -eq 'D' -and $year -ge 2) { $scale = 0.90d; $load -= 0.06d }
        if ($id -eq 'E' -and $year -ge 3) { $scale = 0.93d; $load -= 0.09d; $qualification = 0.08d }
        if ($year -in @(13,14)) { $load -= 0.05d; $px *= 0.91d; $baseFlash *= 0.93d }

        $dramShipped = $dramUnits * $dramShare[$id][$k]
        $nandShipped = $nandUnits * $caseNandShare[$id][$k]
        $hbm = $dramShipped * $hbmVolumeMix[$j] * $caseHbmMix[$id][$k]
        $plain = $dramShipped - $hbm
        $dataFlash = $nandShipped * $enterpriseNandMix[$j]
        $clientFlash = ($nandShipped - $dataFlash) * 0.72d
        $embeddedFlash = $nandShipped - $dataFlash - $clientFlash
        $cloud = $px * ($hbm * $premium + $plain * 0.35d * 1.09d)
        $core = $px * $plain * 0.24d * 1.05d + $baseFlash * $dataFlash * 1.24d
        $client = $px * $plain * 0.29d * 0.89d + $baseFlash * $clientFlash * 0.92d
        $embedded = $px * $plain * 0.12d * 0.94d + $baseFlash * $embeddedFlash * 0.98d
        $fourSegmentSales = $cloud + $core + $client + $embedded
        $miscSales = 0.04d + 0.00005d * $fourSegmentSales
        $sales = $fourSegmentSales + $miscSales

        $waferCost = $dramCashUnit[$j] * ($plain * (0.35d * 1.06d + 0.24d * 1.03d + 0.29d * 0.95d + 0.12d * 1.04d) + $hbm * 1.55d)
        $packagingCost = $hbm * ($hbmPackagingCost[$j] + $qualification)
        $flashCost = $nandCashUnit[$j] * (1.20d * $dataFlash + 0.95d * $clientFlash + $embeddedFlash)
        $variable = ($waferCost + $packagingCost + $flashCost) * $caseUnitCost[$id][$k]
        $factory = $fixedFactory[$j] * $scale * (1d + (0.95d - $load) * 1.8d)
        $factoryCash = $variable + $factory
        $sbc = 1.42d + 0.0015d * $fourSegmentSales + 0.115d * [decimal]$j
        $ipCash = 0d
        if ($year -le 5) { $ipCash = 0.120d }
        $operatingExpenses = ($rdBase[$j] + $sgBase[$j]) * $scale + $sbc + 0.23d + 0.0007d * $fourSegmentSales + $miscSales * 0.85d + $ipCash

        $capex = $netCapex[$id][$j]
        if ($year -eq 1) { $capex = $p1Capex }
        $buildingFraction = 0.28d
        if ($year -le 3) { $buildingFraction = 0.43d }
        $transfers = 0.43d * $building
        $currentInService = $capex * (1d - $buildingFraction) + $transfers
        $depreciation = 0.196d * ([Math]::Max(0d,$plant + $plantToAccounting - $building) + $currentInService / 2d) + 0.08d
        $ebit = $sales - $factoryCash - $operatingExpenses - $depreciation
        $inventoryDays = 123d
        if ($year -in @(3,4)) { $inventoryDays += 18d }
        $nextWorking = (56d * $sales + $inventoryDays * ($factoryCash + $depreciation) - 60d * $factoryCash) / 365d - 0.024d * $sales
        if ($freeze -and $year -gt $metadata.Prefade) {
            $benchmark = $slidingRows[$metadata.Prefade - 1]
            $growthRelative = $sales / $benchmark.Revenue
            $ebit = $benchmark.Ebit * $growthRelative
            $depreciation = $benchmark.Depreciation * $growthRelative
            $capex = $benchmark.Capex * $growthRelative
            $nextWorking = $benchmark.WorkingCapital * $growthRelative
        }

        $borrowingCost = 0.0525d
        if ($id -eq 'D' -and $year -ge 3) { $borrowingCost = 0.0625d }
        if ($id -eq 'E' -and $year -ge 3 -and $year -le 7) { $borrowingCost = 0.0725d }
        $interest = $debt * $borrowingCost
        $taxRate = 0.18d
        if ($year -le 4) { $taxRate = $taxRates[$j] }
        $preTax = $ebit - $interest
        $beforeCredits = [Math]::Max(0d,$preTax * $taxRate)
        if ($preTax -lt 0d) { $lossTaxAsset += -$preTax * 0.04d }
        if ($year -le 3) { $beforeCredits -= [Math]::Min($beforeCredits, $taxCashBenefits[$j]) }
        $lossUsed = [Math]::Min($beforeCredits * 0.12d, $lossTaxAsset)
        $lossTaxAsset -= $lossUsed
        $tax = $beforeCredits - $lossUsed
        $income = $preTax - $tax

        $newCash = $operatingCash + [Math]::Max(0d,$sales - 100d) * 0.006d
        $workingUse = $nextWorking - $working + $newCash - $cash
        $oldTaxCash = 0d
        if ($year -le 3) { $oldTaxCash = $paymentSchedule[$j] }
        $netCapitalUse = $capex - $depreciation + $workingUse + $oldTaxCash
        $newLoans = [Math]::Max(-$debt,$loanRate * $netCapitalUse)
        $depositRepayment = 0d
        if ($year -le 5) { $depositRepayment = $depositRunoff[$j] }
        $owner = $income + $depreciation - $capex - $workingUse - $oldTaxCash + $newLoans - $depositRepayment
        $discountFactor *= 1d / (1d + $discountRate)
        $pv = $owner * $discountFactor
        $netPresent += $pv

        $working = $nextWorking
        $cash = $newCash
        $other += $oldTaxCash
        $plant += $capex - $depreciation
        $building += $capex * $buildingFraction - $transfers
        $bookEquity += $income - $owner
        $debt += $newLoans
        $deposits -= $depositRepayment
        $newCapital = $plant + $working + $other + $cash
        if ([Math]::Abs($newCapital - $debt - $deposits - $bookEquity) -gt 0.00000001d -or
            [Math]::Abs($newCapital - $capital - $netCapitalUse) -gt 0.00000001d) { throw "Balance residual in $id period $year." }
        $capital = $newCapital
        $slidingRows.Add([pscustomobject]@{ID=$id;Period=$year;Revenue=$sales;Cloud=$cloud;Core=$core;Mobile=$client;Auto=$embedded;AllOther=$miscSales;
            DramSales=$fourSegmentSales-$baseFlash*(1.24d*$dataFlash+0.92d*$clientFlash+0.98d*$embeddedFlash); HbmSales=$px*$hbm*$premium;
            Variable=$variable;Factory=$factory;OpEx=$operatingExpenses;Ebit=$ebit;Margin=$ebit/$sales;Interest=$interest;Tax=$tax;NetIncome=$income;
            Depreciation=$depreciation;Capex=$capex;WCInvestment=$workingUse;OtherInvestment=$oldTaxCash;NewDebt=$newLoans;DepositRepayment=$depositRepayment;
            OwnerCash=$owner;PresentValue=$pv;Ppe=$plant;Construction=$building;WorkingCapital=$working;Other=$other;Cash=$cash;InvestedCapital=$capital;
            Debt=$debt;Deposits=$deposits;OperatingEquity=$bookEquity})
    }
    $final = $slidingRows[$slidingRows.Count - 1]
    $returnOnGrowth = $metadata.Return
    if ($returnOnGrowth -eq 0d) { $returnOnGrowth = $discountRate }
    $nextEbit = $final.Ebit * (1d + $nominalGrowth)
    $nextNopat = $nextEbit * 0.82d
    $nextInterestRate = 0.0525d
    if ($id -eq 'D') { $nextInterestRate = 0.0625d }
    $nextIncome = ($nextEbit - $debt * $nextInterestRate) * 0.82d
    $requiredInvestment = $nominalGrowth * $nextNopat / $returnOnGrowth
    $nextOwnerCash = $nextIncome - $requiredInvestment + $loanRate * $requiredInvestment
    $terminalValue = $nextOwnerCash / ($discountRate - $nominalGrowth)
    $equity = $netPresent + $terminalValue * $discountFactor + $excess
    return [pscustomobject]@{ID=$id; Name=$metadata.Name; Probability=$metadata.Probability; Equity=$equity;
        PerShare=[Math]::Max(0d,$equity)/$Shares; Rows=$slidingRows; PVYears=$netPresent; PVTerminal=$terminalValue*$discountFactor;
        R=$returnOnGrowth; TerminalNopat=$nextNopat; TerminalInvestment=$requiredInvestment; TerminalNI=$nextIncome; TerminalCF=$nextOwnerCash;
        TerminalValue=$terminalValue; TerminalOpeningDebt=$debt}
}

$checkRows = [Collections.Generic.List[object]]::new()
$allAnnual = [Collections.Generic.List[object]]::new()
$terminalRows = [Collections.Generic.List[object]]::new()
$sumProbabilities = 0d
$weightedPrinted = 0d
$jsonRows = [Collections.Generic.List[string]]::new()
foreach ($id in $cases.Keys) {
    $main = Get-OperatingPath $id $requiredReturn $false $false
    $less = Get-OperatingPath $id ($requiredReturn - 0.01d) $false $false
    $more = Get-OperatingPath $id ($requiredReturn + 0.01d) $false $false
    $borrowing = Get-OperatingPath $id $requiredReturn $false $true
    $held = Get-OperatingPath $id $requiredReturn $true $false
    $price = [Math]::Round($main.PerShare,2,[MidpointRounding]::AwayFromZero)
    $sumProbabilities += $main.Probability
    $weightedPrinted += $price * $main.Probability
    $checkRows.Add([pscustomobject]@{ID=$id;Name=$main.Name;Probability=$main.Probability;PerShare=$price;
        Unfloored=[Math]::Round($main.Equity/$Shares,2); Minus100=[Math]::Round($less.PerShare,2);
        Plus100=[Math]::Round($more.PerShare,2);NoBorrow=[Math]::Round($borrowing.PerShare,2);HeldRatios=[Math]::Round($held.PerShare,2)})
    $jsonRows.Add(('  {{"name": {0}, "probability": {1}, "fair_value": {2}}}' -f (ConvertTo-Json -InputObject $main.Name -Compress),
        $main.Probability.ToString('0.00',[cultureinfo]::InvariantCulture),$price.ToString('0.00',[cultureinfo]::InvariantCulture)))
    foreach ($annual in $main.Rows) { $allAnnual.Add($annual) }
    if ($id -ne 'F') {
        $terminalRows.Add([pscustomobject]@{ID=$id; PVYears=$main.PVYears; PVTerminal=$main.PVTerminal; R=$main.R;
            TerminalNopat=$main.TerminalNopat;TerminalNI=$main.TerminalNI; TerminalInvestment=$main.TerminalInvestment; TerminalCF=$main.TerminalCF;
            TerminalValue=$main.TerminalValue;TerminalOpeningDebt=$main.TerminalOpeningDebt;P5=$main.Rows[4].Revenue;P10=$main.Rows[9].Revenue})
    }
}
if ([Math]::Abs($sumProbabilities - 1d) -gt 0.000000001d) { throw 'Incorrect total probability' }
$payload = '[' + [Environment]::NewLine + ($jsonRows -join (',' + [Environment]::NewLine)) + [Environment]::NewLine + ']'
$parsed = ConvertFrom-Json -InputObject $payload
if ($parsed.Count -ne $checkRows.Count) { throw 'Incorrect JSON outcome count.' }
for ($i=0; $i -lt $parsed.Count; $i++) {
    if (@($parsed[$i].PSObject.Properties).Count -ne 3 -or $parsed[$i].name -ne $checkRows[$i].Name -or
        [decimal]$parsed[$i].probability -ne $checkRows[$i].Probability -or [decimal]$parsed[$i].fair_value -ne $checkRows[$i].PerShare) {
        throw 'The JSON did not agree with the checked outcome table.'
    }
}
'Required return {0:P2}, invested capital {1:F3}, L {2:P6}, opening excess assets {3:F6}, weighted fair value from printed cents {4:F2}' -f $requiredReturn,$investmentBase,$debtFraction,$excess,$weightedPrinted
$checkRows | Format-Table -AutoSize | Out-String -Width 160
$terminalRows | Format-Table -AutoSize | Out-String -Width 260
if ($Publish) {
    $checkRows | Export-Csv -LiteralPath (Join-Path $PSScriptRoot '03-refute-values.csv') -NoTypeInformation
    $allAnnual | Export-Csv -LiteralPath (Join-Path $PSScriptRoot '03-refute-annual.csv') -NoTypeInformation
    $terminalRows | Export-Csv -LiteralPath (Join-Path $PSScriptRoot '03-refute-terminal.csv') -NoTypeInformation
    $payload | Set-Content -LiteralPath (Join-Path $PSScriptRoot '03-refute-checked-outcomes.json') -Encoding UTF8
}
