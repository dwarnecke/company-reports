param([switch]$Detailed)

$ErrorActionPreference = 'Stop'
# Only raw forecast assumptions are shared. This script never loads 03-model-dcf.ps1 or model schedules.
. (Join-Path $PSScriptRoot '03-model-inputs.ps1')

$officialTenYear = [decimal]0.0493      # Treasury 11/30/2026, 10 Yr
$officialPremium = [decimal]0.0441      # Damodaran 11/01/2026, TTM adjusted payout
$auditRate = $officialTenYear + $officialPremium
$appliedCorrections = [ordered]@{
    R1 = @{ A = 'Hurdle' }             # Existing agreements expire before terminal.
    R2 = @{ B = 'Hurdle' }             # Proven HBM barrier lacks evidence of sufficient terminal NOPAT coverage.
    R3 = @{ RestrictedSecurityCashUse = [decimal]0.001 } # Netlist October 7 completed cash purchase.
}
$kioxiaReturnBenchmark = [decimal]0.18
$publishedValues = @{ A = 1198.02; B = 1163.49; C = 761.82; D = 427.22; E = 498.59 }
$publishedSensitivities = @{
    A = @(1404.96, 1051.00, 1181.43, 2047.51); B = @(1372.77, 1015.33, 1144.76, 2061.61)
    C = @(867.80, 684.38, 748.85, 1560.29); D = @(458.56, 402.08, 420.49, 1062.30)
    E = @(547.40, 460.01, 487.21, 1312.29)
}

# USD billions, from Micron FY2026 Form 10-K, statements of operations and cash flows.
$historic = @(
    @{Year = 2026; Sales = 133.188; Cogs = 25.684; Research = 5.650; Admin = 1.947; OtherExpense = 0.567; Pretax = 99.671; Tax = 14.761; EquityIncome = 0.059; DA = 9.503; PpeCash = 30.712; Grants = 3.316; SbcPnl = 1.282; SbcCfs = 1.333; AR = -25.206; Inv = -2.017; AP = 8.707; OCL = 3.141; CFO = 89.675},
    @{Year = 2025; Sales = 37.378; Cogs = 22.505; Research = 3.798; Admin = 1.205; OtherExpense = 0.100; Pretax = 9.654; Tax = 1.124; EquityIncome = 0.009; DA = 8.352; PpeCash = 15.857; Grants = 2.005; SbcPnl = 0.975; SbcCfs = 0.972; AR = -1.776; Inv = 0.520; AP = 0.862; OCL = -0.272; CFO = 17.525},
    @{Year = 2024; Sales = 25.111; Cogs = 19.498; Research = 3.430; Admin = 1.129; OtherExpense = -0.250; Pretax = 1.240; Tax = 0.451; EquityIncome = -0.011; DA = 7.780; PpeCash = 8.386; Grants = 0.315; SbcPnl = 0.821; SbcCfs = 0.833; AR = -3.581; Inv = -0.488; AP = 1.915; OCL = 0.989; CFO = 8.507}
)

function ReadNumeric([string]$Series) {
    foreach ($token in ($Series -split ' +')) {
        [decimal]::Parse($token, [Globalization.CultureInfo]::InvariantCulture)
    }
}

function Total([decimal[]]$Amounts) {
    $result = [decimal]0
    foreach ($amount in $Amounts) { $result += $amount }
    $result
}

function Df([decimal]$Rate, [int]$N) {
    $result = [decimal]1
    for ($step = 1; $step -le $N; $step++) { $result *= (1 + $Rate) }
    $result
}

function TradeBalances([decimal]$Revenue, [decimal]$Cogs, [int]$Index) {
    $ca = $Revenue * ($capitalCashFloor + $otherAssetRate + $receivableDays[$Index] / [decimal]365) +
        $Cogs * $inventoryDays[$Index] / [decimal]365
    $cl = $Revenue * $customerCurrentAccrualRate + $Cogs * $accrualDays[$Index] / [decimal]365
    [pscustomobject]@{ Assets = $ca; Liabilities = $cl }
}

function Audit-Path($Case, [decimal]$Rate, [decimal]$EconomicReturn, [bool]$Borrow, [bool]$Freeze, [decimal]$OpeningExcess) {
    $periodSegments = [decimal[]]@(0, 0, 0, 0, 0)
    $currentQuarterSegments = $quarterRevenue.Clone()
    $qRevenue = [decimal[]]@(0, 0, 0, 0, 0)
    $qGross = @(ReadNumeric $Case.QuarterGM)
    $qOp = @(ReadNumeric $Case.QuarterOpex)
    $qCapex = @(ReadNumeric $Case.QuarterCapex)
    $periodOneGross = [decimal]0
    $periodOneExpense = [decimal]0
    $periodOneCapex = [decimal]0
    for ($fiscalQuarter = 0; $fiscalQuarter -lt 5; $fiscalQuarter++) {
        if ($fiscalQuarter -gt 0) {
            $changes = $Case.NextQuarter
            if ($fiscalQuarter -lt 4) { $changes = $Case.FY27Quarters[$fiscalQuarter - 1] }
            $increment = @(ReadNumeric $changes)
            for ($i = 0; $i -lt 5; $i++) { $currentQuarterSegments[$i] *= (100 + $increment[$i]) / 100 }
        }
        $qRevenue[$fiscalQuarter] = Total $currentQuarterSegments
        $weight = $auditWeights[$fiscalQuarter]
        for ($i = 0; $i -lt 5; $i++) { $periodSegments[$i] += $currentQuarterSegments[$i] * $weight }
        $periodOneGross += $qRevenue[$fiscalQuarter] * $qGross[$fiscalQuarter] / 100 * $weight
        $periodOneExpense += $qOp[$fiscalQuarter] * $weight
        $periodOneCapex += $qCapex[$fiscalQuarter] * $weight
    }
    $oneRevenue = Total $periodSegments
    $startMargin = $periodOneGross / $oneRevenue
    $startRd = $periodOneExpense * $quarterRAndDShare
    $startSga = $periodOneExpense - $startRd
    $volume = @{}
    $prices = @{}
    $longPrice = [decimal[]]@(1, 1, 1, 1)
    $priceIndex = $longPrice.Clone()
    for ($i = 0; $i -lt 4; $i++) {
        $baselineVolumes = @(ReadNumeric $bitGrowth[$i])
        $shiftVolumes = @(ReadNumeric $Case.VolumeAdjustment[$i])
        $baselinePrices = @(ReadNumeric $basePrice[$i])
        $shiftPrices = @(ReadNumeric $Case.PriceAdjustment[$i])
        $volume[$i] = for ($j = 0; $j -lt 9; $j++) {
            (100 + $baselineVolumes[$j] + $shiftVolumes[$j]) / 100
        }
        $prices[$i] = for ($j = 0; $j -lt 9; $j++) {
            $factor = (100 + $baselinePrices[$j] + $shiftPrices[$j]) / 100
            $longPrice[$i] *= $factor
            $factor
        }
    }

    $grossNorm = @(ReadNumeric $Case.NormalGM)
    $drag = @(ReadNumeric $Case.OperatingDrag)
    $research = @(ReadNumeric $Case.RAndD)
    $selling = @(ReadNumeric $Case.SGandA)
    $capexRatio = @(ReadNumeric $Case.CapexRates)
    $commission = @(ReadNumeric $Case.Commission)
    $effectiveTaxes = @(ReadNumeric $Case.Taxes)
    $deposits = @(ReadNumeric $Case.DepositBalances)
    $segmentSpread = [decimal[]]@(-0.032, 0.023, 0.023, -0.025)
    $yearRows = [Collections.Generic.List[object]]::new()
    $debt = $filedDebt + $stubBorrowing
    $oldNetWorking = $openingNetWorking
    $accumulatedOtherAssets = $nonCurrentOperatingAssets
    $plantInService = $openingInService
    $construction = $openingConstruction
    $equityFromFlows = $openingOperatingEquity
    $cumulativePv = [decimal]0
    $maxGap = [decimal]0
    $priorRevenue = $null

    for ($n = 1; $n -le 10; $n++) {
        $k = $n - 1
        $index = $n - 2
        $interest = $debt * $borrowingCost
        $rateOfTax = $effectiveTaxes[$k] / 100
        if ($n -eq 1) {
            $revenue = $oneRevenue
            $gross = $periodOneGross
            $ebit = $gross - $periodOneExpense
        }
        else {
            $siteGross = [decimal]0
            for ($i = 0; $i -lt 4; $i++) {
                $periodSegments[$i] *= $volume[$i][$index] * $prices[$i][$index]
                $priceIndex[$i] *= $prices[$i][$index]
                $floor = $grossNorm[$i] / 100
                $grossMargin = $floor + ($startMargin + $segmentSpread[$i] - $floor) *
                    ($priceIndex[$i] - $longPrice[$i]) / (1 - $longPrice[$i])
                $siteGross += $grossMargin * $periodSegments[$i]
            }
            $periodSegments[4] *= (1 + $otherRevenueLongGrowth)
            $revenue = Total $periodSegments
            $gross = $siteGross + [decimal]0.25 * $periodSegments[4] - $drag[$index] * $revenue / 100
            $rd = [math]::Max($startRd, $revenue * $research[$index] * $researchRamp[$index] / 100)
            $sga = [math]::Max($startSga, $revenue * $selling[$index] * $sellingRamp[$index] / 100)
            $license = [decimal]0
            if ($n -le 4) { $license = [decimal]0.12 }
            if ($n -eq 5) { $license = [decimal]0.10 }
            $ebit = $gross - $rd - $sga - $license
            if ($Freeze) {
                $gross = $yearRows[0].Gross * $revenue / $oneRevenue
                $ebit = $yearRows[0].Ebit * $revenue / $oneRevenue
            }
        }

        $preTax = $ebit - $interest
        $income = $preTax - [math]::Max([decimal]0, $preTax * $rateOfTax - $modeledCreditUse[$k])
        $taxPayable = [decimal]0
        if ($n -eq 1) { $taxPayable = $filedNoncurrentTaxes }
        $trade = TradeBalances $revenue ($revenue - $gross) $k
        if ($Freeze -and $n -gt 1) {
            $trade.Assets = $yearRows[0].CurrentAssets * $revenue / $oneRevenue
            $trade.Liabilities = $yearRows[0].CurrentLiabilities * $revenue / $oneRevenue
        }
        $netWorking = $trade.Assets - $trade.Liabilities - $deposits[$k] - $taxPayable
        $changeWorking = $netWorking - $oldNetWorking
        $otherInvestment = $Case.OtherInvestment * $revenue

        $commissionFromExisting = $construction * $commission[$k] / 100
        if ($n -eq 1) { $capex = $periodOneCapex - $interest * $shareOfInterestEmbeddedInGuidedCapex }
        elseif ($Freeze) { $capex = $yearRows[0].Capex * $revenue / $oneRevenue }
        elseif ($n -lt 10) { $capex = $capexRatio[$index] * $revenue / 100 }
        else {
            $capitalBeforeWcAtTerminalGrowth = $Case.G * $ebit * (1 - $rateOfTax) / $EconomicReturn -
                $netWorking * $Case.G / (1 + $Case.G) - $otherInvestment
            $capex = ($capitalBeforeWcAtTerminalGrowth + $depreciationRate * ($plantInService + $commissionFromExisting / 2)) /
                (1 - $directInService * $depreciationRate / 2)
        }
        $transfer = $commissionFromExisting + $directInService * $capex
        $da = $depreciationRate * ($plantInService + $transfer / 2)
        if ($Freeze -and $n -gt 1) { $da = $yearRows[0].DA * $revenue / $oneRevenue }
        $netCapital = $capex - $da + $changeWorking + $otherInvestment
        $newDebt = [decimal]0
        if ($Borrow) { $newDebt = [math]::Max(-$debt, $auditLeverage * $netCapital) }
        $cashToOwners = $income + $da - $capex - $changeWorking - $otherInvestment + $newDebt
        $debt += $newDebt

        $construction += $capex - $transfer
        $plantInService += $transfer - $da
        $accumulatedOtherAssets += $otherInvestment
        $bookAssets = $trade.Assets + $construction + $plantInService + $accumulatedOtherAssets
        $bookLiabilities = $trade.Liabilities + $deposits[$k] + $taxPayable + $filedCapexPayable + $nonCurrentOperatingLiabilities
        $equityFromFlows += $income - $cashToOwners
        $gap = [math]::Abs($bookAssets - $bookLiabilities - $debt - $equityFromFlows)
        $maxGap = [math]::Max($gap, $maxGap)
        if ($gap -gt [decimal]0.00000001) { throw "Independent balance sheet failed in $($Case.Name), P$n." }
        $periodPv = $cashToOwners / (Df $Rate $n)
        $cumulativePv += $periodPv
        $growth = [decimal]0
        if ($null -ne $priorRevenue) { $growth = $revenue / $priorRevenue - 1 }
        $yearRows.Add([pscustomobject]@{
            P = $n; Revenue = $revenue; Segments = $periodSegments.Clone(); Growth = $growth; Gross = $gross; Ebit = $ebit; NI = $income; Interest = $interest
            DA = $da; Capex = $capex; ChangeWC = $changeWorking; Other = $otherInvestment; Borrowing = $newDebt
            OwnerCash = $cashToOwners; PV = $periodPv; CurrentAssets = $trade.Assets; CurrentLiabilities = $trade.Liabilities
            NetWC = $netWorking; Assets = $bookAssets; OpLiab = $bookLiabilities; Debt = $debt; Equity = $equityFromFlows
        })
        $oldNetWorking = $netWorking
        $priorRevenue = $revenue
    }
    $last = $yearRows[9]
    $nextEbit = $last.Ebit * (1 + $Case.G)
    $afterTax = 1 - $effectiveTaxes[9] / 100
    $nextNopat = $nextEbit * $afterTax
    $investment = $nextNopat * $Case.G / $EconomicReturn
    $nextNI = ($nextEbit - $last.Debt * $borrowingCost) * $afterTax
    $terminalNetDebt = [decimal]0
    if ($Borrow) { $terminalNetDebt = $auditLeverage * $investment }
    $terminalCash = $nextNI - $investment + $terminalNetDebt
    $fromRatios = ($last.Capex - $last.DA + $last.Other) * (1 + $Case.G) + $last.NetWC * $Case.G
    if (-not $Freeze -and [math]::Abs($fromRatios - $investment) -gt [decimal]0.00000001) {
        throw "Independent terminal investment identity failed for $($Case.Name)."
    }
    $terminalValue = $terminalCash / ($Rate - $Case.G)
    $terminalPV = $terminalValue / (Df $Rate 10)
    $raw = ($cumulativePv + $terminalPV + $OpeningExcess) / $dilutedShares
    [pscustomobject]@{
        Rows = $yearRows; PV = $cumulativePv; PVTerminal = $terminalPV; TV = $terminalValue
        Value = [math]::Max([decimal]0, $raw); Raw = $raw
        P11Nopat = $nextNopat; P11Investment = $investment; P11OwnerCash = $terminalCash
        P11LiteralRatioInvestment = $fromRatios; R = $EconomicReturn; ReinvestmentRate = $Case.G / $EconomicReturn
        MaxLedgerGap = $maxGap; FY27Sales = (Total $qRevenue[0..3]); QuarterSales = $qRevenue
    }
}

function Audit-ScenarioSet($Overrides, [bool]$RunSensitivities) {
    $detail = [ordered]@{}
    $weighted = [decimal]0
    $prob = [decimal]0
    $scenarioExcess = $auditExcess - [decimal]$Overrides['RestrictedSecurityCashUse']
    foreach ($id in $cases.Keys) {
        $case = $cases[$id]
        $returnChoice = $case.Return
        if ($Overrides.Contains($id)) { $returnChoice = $null }
        $returnForBase = $auditRate
        if ($null -ne $returnChoice) { $returnForBase = [decimal]$returnChoice }
        $point = Audit-Path $case $auditRate $returnForBase $true $false $scenarioExcess
        $entry = @{ Point = $point }
        if ($RunSensitivities) {
            $minusRate = $auditRate - [decimal]0.01
            $plusRate = $auditRate + [decimal]0.01
            $minusReturn = $returnForBase
            $plusReturn = $returnForBase
            if ($null -eq $returnChoice) {
                $minusReturn = $minusRate
                $plusReturn = $plusRate
            }
            $entry.Minus = Audit-Path $case $minusRate $minusReturn $true $false $scenarioExcess
            $entry.Plus = Audit-Path $case $plusRate $plusReturn $true $false $scenarioExcess
            $entry.NoNewDebt = Audit-Path $case $auditRate $returnForBase $false $false $scenarioExcess
            $entry.Frozen = Audit-Path $case $auditRate $returnForBase $true $true $scenarioExcess
        }
        $detail[$id] = $entry
        $weighted += $point.Value * $case.Probability
        $prob += $case.Probability
    }
    $assetRecovery = $distressCash + $distressReceivables + $distressInventory + $distressPlantAndIP
    $claims = $distressAdministration + $distressSecuredAndLeaseClaims + $distressUnsecuredFunding + $distressTaxesDepositsAndTradeClaims
    $distressed = ($assetRecovery - $claims) / (Df $auditRate $restructuringPeriod) / $dilutedShares
    $distressedFloor = [math]::Max([decimal]0, $distressed)
    $weighted += $distressedFloor * $restructuringProbability
    $prob += $restructuringProbability
    if ($prob -ne [decimal]1) { throw 'Probabilities do not sum to one.' }
    [pscustomobject]@{
        Cases = $detail; Weighted = $weighted; FRaw = $distressed; FValue = $distressedFloor
    }
}

if ([decimal]121 / (Df ([decimal]0.10) 2) -ne [decimal]100) { throw 'Known decimal discount test failed.' }
foreach ($prior in $historic) {
    $historicalEbit = [decimal]$prior.Sales - [decimal]$prior.Cogs - [decimal]$prior.Research - [decimal]$prior.Admin - [decimal]$prior.OtherExpense
    $historicalIncome = [decimal]$prior.Pretax - [decimal]$prior.Tax + [decimal]$prior.EquityIncome
    $historicalWc = -([decimal]$prior.AR + [decimal]$prior.Inv + [decimal]$prior.AP + [decimal]$prior.OCL)
    "FY$($prior.Year) | Revenue $($prior.Sales) | EBIT $historicalEbit | NI $historicalIncome | DA $($prior.DA) | net capex $([decimal]$prior.PpeCash - [decimal]$prior.Grants) | WC use $historicalWc | SBC in earnings $($prior.SbcPnl) | SBC cash flow $($prior.SbcCfs) | CFO $($prior.CFO)"
}

$guideDays = [decimal]($guidedQuarterEnd - $filedDate).Days
$passed = [decimal]($valuationDate - $filedDate).Days
$nextDays = [decimal]($nextQuarterEnd - $nextFiscalYearStart).Days
$nextIncluded = [decimal]($valuationDate.AddYears(1) - $nextFiscalYearStart).Days
$elapsed = $passed / $guideDays
$auditWeights = [decimal[]]@((($guideDays - $passed) / $guideDays), 1, 1, 1, ($nextIncluded / $nextDays))

$bookWorkingAssets = $filedReceivables - $filedGrantReceivables + $filedInventory + $filedOtherCurrentAssets +
    $capitalCashFloor * $filedRevenue
$bookWorkingLiabilities = $filedAccruedPayables - $filedCapexPayable - $filedCurrentTaxes + $filedOtherCurrentLiabilities
$bookTax = $filedCurrentTaxes + $filedNoncurrentTaxes
$nonCurrentOperatingAssets = $filedAssets - $filedCashAndMarketable - $filedRestrictedCash - $privateInvestments -
    ($bookWorkingAssets - $capitalCashFloor * $filedRevenue) - $filedPpe
$nonCurrentOperatingLiabilities = $filedAssets - $filedEquity - $filedDebt - $bookWorkingLiabilities - $filedCapexPayable - $bookTax - $filedDeposits
$bookCapital = $filedEquity + $filedDebt - $filedCashAndMarketable + $capitalCashFloor * $filedRevenue - $filedRestrictedCash - $privateInvestments
$auditLeverage = $filedDebt / $bookCapital

$quarterGuide = Total $quarterRevenue
$stubTrades = TradeBalances (4 * $quarterGuide) (4 * $quarterGuide * (1 - $guidedGrossMargin)) 0
$openTradeAssets = $bookWorkingAssets * (1 - $elapsed) + $stubTrades.Assets * $elapsed
$openTradeLiabilities = $bookWorkingLiabilities * (1 - $elapsed) + $stubTrades.Liabilities * $elapsed
$openingNetWorking = $openTradeAssets - $openTradeLiabilities - $bookTax + $stubCurrentTaxSettlement - $filedDeposits - $stubDepositChange
$stubNetTradeInvestment = $openingNetWorking - ($bookWorkingAssets - $bookWorkingLiabilities - $bookTax - $filedDeposits)
$stubCostOfDebt = $filedDebt * $borrowingCost * $passed / 365
$interimCapex = $guidedCashCapex * $elapsed - $stubCostOfDebt * $shareOfInterestEmbeddedInGuidedCapex
$interimDA = $quarterAssumedDandA * $elapsed
$interimTransfer = ($filedConstruction * [decimal]0.07 + $guidedCashCapex * $directInService) * $elapsed
$openingConstruction = $filedConstruction + $interimCapex - $interimTransfer
$openingInService = $filedPpe - $filedConstruction + $interimTransfer - $interimDA
$openingOperatingEquity = $openingNetWorking + $openingConstruction + $openingInService + $nonCurrentOperatingAssets -
    $filedCapexPayable - $nonCurrentOperatingLiabilities - $filedDebt - $stubBorrowing
$stubEarned = ((($quarterGuide * $guidedGrossMargin - $guidedOperatingExpenses + $quarterPretaxInterestIncome) * $elapsed) -
    $stubCostOfDebt) * (1 - $guidedTax)
$dividendPaid = $declaredDividendPerShare * $octoberBasicShares
$cashOverOperatingMinimum = $filedCashAndMarketable - $capitalCashFloor * $filedRevenue + $stubEarned + $interimDA - $interimCapex -
    $stubNetTradeInvestment + $stubBorrowing - $dividendPaid
$auditExcess = $cashOverOperatingMinimum - $foreignLiquidityReserve + $privateInvestments

"Rate $auditRate | Leverage $auditLeverage | Sept IC $bookCapital | Excess $auditExcess | Stub income $stubEarned | WC $stubNetTradeInvestment | Opening equity $openingOperatingEquity"
"Day weights elapsed $passed/$guideDays, remaining $($guideDays - $passed)/$guideDays, FY28 Q1 $nextIncluded/$nextDays"
$baseline = Audit-ScenarioSet ([ordered]@{}) $true
$oldB = $baseline.Cases.B.Point
$requiredProtectedShare = (1 / $auditRate - 1 / $oldB.R) / (1 / $auditRate - 1 / $kioxiaReturnBenchmark)
$maxCloudContribution = ($oldB.Rows[9].Segments[0] * (@(ReadNumeric $cases.B.NormalGM)[0] / 100)) / $oldB.Rows[9].Ebit
"B required protected share $requiredProtectedShare | Entire CMBU gross profit / EBIT upper bound $maxCloudContribution"
$maxRoundingDelta = [decimal]0
foreach ($key in $cases.Keys) {
    $caseCheck = $baseline.Cases[$key]
    if ([math]::Round($caseCheck.Point.Value, 2) -ne [decimal]$publishedValues[$key]) { throw "Published base case mismatch for $key." }
    $checks = @($caseCheck.Minus.Value, $caseCheck.Plus.Value, $caseCheck.NoNewDebt.Value, $caseCheck.Frozen.Value)
    for ($index = 0; $index -lt 4; $index++) {
        $difference = [math]::Abs($checks[$index] - [decimal]$publishedSensitivities[$key][$index])
        $maxRoundingDelta = [math]::Max($difference, $maxRoundingDelta)
        if ([math]::Round($checks[$index], 2) -ne [decimal]$publishedSensitivities[$key][$index]) {
            throw "Published sensitivity mismatch for $key, test $index."
        }
    }
}
"All published going-concern values and sensitivities matched to cents. Max sensitivity rounding difference $maxRoundingDelta"
$allChanges = [ordered]@{}
$previous = $baseline
foreach ($finding in $appliedCorrections.Keys) {
    foreach ($id in $appliedCorrections[$finding].Keys) { $allChanges[$id] = $appliedCorrections[$finding][$id] }
    $changed = Audit-ScenarioSet $allChanges $false
    "$finding weighted effect $($changed.Weighted - $previous.Weighted)"
    $affected = $appliedCorrections[$finding].Keys
    if ($appliedCorrections[$finding].ContainsKey('RestrictedSecurityCashUse')) { $affected = $cases.Keys }
    foreach ($id in $affected) {
        "$finding $id previous $($previous.Cases[$id].Point.Value) corrected $($changed.Cases[$id].Point.Value)"
    }
    $previous = $changed
}
$corrected = Audit-ScenarioSet $allChanges $true
foreach ($id in $cases.Keys) {
    $earlier = $baseline.Cases[$id]
    $now = $corrected.Cases[$id]
    $row1 = $now.Point.Rows[0]
    $yearFour = $now.Point.Rows[3]
    $lastRow = $now.Point.Rows[9]
    [pscustomobject]@{
        ID = $id; Base = $earlier.Point.Value; Final = $now.Point.Value; EarlierPV = $earlier.Point.PV
        EarlierPVTerminal = $earlier.Point.PVTerminal; PV = $now.Point.PV; PVTerminal = $now.Point.PVTerminal
        Minus100 = $now.Minus.Value; Plus100 = $now.Plus.Value; NoNewDebt = $now.NoNewDebt.Value; Frozen = $now.Frozen.Value
        R = $now.Point.R; Nopat = $now.Point.P11Nopat; Reinvest = $now.Point.P11Investment; P11Cash = $now.Point.P11OwnerCash
        FinalP10Capex = $lastRow.Capex; FinalP10DandA = $lastRow.DA; FinalP10Debt = $lastRow.Debt
        P1Sales = $row1.Revenue; P1GrossMargin = $row1.Gross / $row1.Revenue; P1Cash = $row1.OwnerCash
        FY27Revenue = $now.Point.FY27Sales; P1Ebit = $row1.Ebit; P4Ebit = $yearFour.Ebit; P4Revenue = $yearFour.Revenue
        P10Ebit = $lastRow.Ebit; P10Revenue = $lastRow.Revenue; P10Growth = $lastRow.Growth
        P4toP10IncrementalEbitMargin = ($lastRow.Ebit - $yearFour.Ebit) / ($lastRow.Revenue - $yearFour.Revenue)
        OriginalFrozenP11Formula = $earlier.Frozen.P11Investment; OriginalFrozenP11Mechanical = $earlier.Frozen.P11LiteralRatioInvestment
        FrozenP11Formula = $now.Frozen.P11Investment; FrozenP11Mechanical = $now.Frozen.P11LiteralRatioInvestment
        BalanceControl = $now.Point.MaxLedgerGap
    } | Format-List
    if ($Detailed) {
        $now.Point.Rows | Select-Object P,Revenue,Growth,Gross,Ebit,NI,DA,Capex,ChangeWC,Other,Borrowing,OwnerCash,PV,Assets,OpLiab,Debt,Equity | Format-Table
    }
}
"F unfloored $($corrected.FRaw) floored $($corrected.FValue)"
"Corrected excess assets $($auditExcess - [decimal]$allChanges['RestrictedSecurityCashUse'])"
"Weighted baseline $($baseline.Weighted) corrected $($corrected.Weighted) | higher diluted count $($corrected.Weighted * $dilutedShares / $alternativeShares)"
