param([switch]$Markdown)

$ErrorActionPreference = 'Stop'
. (Join-Path $PSScriptRoot '03-model-inputs.ps1')

function NumberSeries([string]$Values) {
    foreach ($value in ($Values -split ' +')) {
        [decimal]::Parse($value, [Globalization.CultureInfo]::InvariantCulture)
    }
}

function SumDecimals([decimal[]]$Values) {
    $sum = [decimal]0
    foreach ($value in $Values) { $sum += $value }
    return $sum
}

function Set-WorkingAssets($State, [decimal]$Sales, [decimal]$CostOfSales, [int]$YearIndex) {
    $State.Cash = $capitalCashFloor * $Sales
    $State.Receivables = $Sales * $receivableDays[$YearIndex] / 365
    $State.Inventory = $CostOfSales * $inventoryDays[$YearIndex] / 365
    $State.OtherCurrentAssets = $Sales * $otherAssetRate
    $State.Payables = $CostOfSales * $accrualDays[$YearIndex] / 365
    $State.OtherCurrentLiabilities = $Sales * $customerCurrentAccrualRate
}

function Read-Balance($State) {
    $coreAssets = $State.Cash + $State.Receivables + $State.Inventory + $State.OtherCurrentAssets
    $coreLiabilities = $State.Payables + $State.OtherCurrentLiabilities
    $taxesPayable = $State.CurrentTaxes + $State.NoncurrentTaxes
    $workingCapital = $coreAssets - $coreLiabilities - $taxesPayable - $State.Deposits
    $property = $State.InService + $State.Construction
    $assets = $coreAssets + $property + $State.OtherAssets
    $liabilities = $coreLiabilities + $filedCapexPayable + $taxesPayable + $State.Deposits + $otherOperatingLiabilities
    [pscustomobject]@{
        CoreWorkingCapital = $coreAssets - $coreLiabilities
        WorkingCapital = $workingCapital
        Property = $property
        Assets = $assets
        OperatingLiabilities = $liabilities
        InvestedCapital = $assets - $liabilities
        Equity = $assets - $liabilities - $State.Debt
    }
}

function QuarterForecast($Case) {
    $quarterSales = @($null, $null, $null, $null, $null)
    $quarterSales[0] = $quarterRevenue
    for ($quarterIndex = 1; $quarterIndex -lt 5; $quarterIndex++) {
        if ($quarterIndex -eq 4) { $increments = @(NumberSeries $Case.NextQuarter) }
        else { $increments = @(NumberSeries $Case.FY27Quarters[$quarterIndex - 1]) }
        $quarterSales[$quarterIndex] = [decimal[]]@(0, 0, 0, 0, 0)
        for ($segment = 0; $segment -lt 5; $segment++) {
            $quarterSales[$quarterIndex][$segment] = $quarterSales[$quarterIndex - 1][$segment] * (1 + $increments[$segment] / 100)
        }
    }
    $grossMargins = @(NumberSeries $Case.QuarterGM)
    $opex = @(NumberSeries $Case.QuarterOpex)
    $spend = @(NumberSeries $Case.QuarterCapex)
    $lengths = [decimal[]]@($remainingQuarterFraction, 1, 1, 1, $nextQuarterFraction)
    $periodSales = [decimal[]]@(0, 0, 0, 0, 0)
    $grossProfit = [decimal]0
    $operatingExpenses = [decimal]0
    $capitalSpending = [decimal]0
    $embeddedSbc = [decimal]0
    $fullYearSales = [decimal]0
    $fullYearCapex = [decimal]0
    $quarterTotals = [decimal[]]@(0, 0, 0, 0, 0)
    for ($quarterIndex = 0; $quarterIndex -lt 5; $quarterIndex++) {
        for ($segment = 0; $segment -lt 5; $segment++) {
            $periodSales[$segment] += $quarterSales[$quarterIndex][$segment] * $lengths[$quarterIndex]
        }
        $revenue = SumDecimals $quarterSales[$quarterIndex]
        $quarterTotals[$quarterIndex] = $revenue
        $grossProfit += $revenue * $grossMargins[$quarterIndex] / 100 * $lengths[$quarterIndex]
        $operatingExpenses += $opex[$quarterIndex] * $lengths[$quarterIndex]
        $capitalSpending += $spend[$quarterIndex] * $lengths[$quarterIndex]
        $embeddedSbc += $quarterSbc[$quarterIndex] * $lengths[$quarterIndex]
        if ($quarterIndex -lt 4) {
            $fullYearSales += $revenue
            $fullYearCapex += $spend[$quarterIndex]
        }
    }
    [pscustomobject]@{
        SegmentSales = $periodSales; GrossProfit = $grossProfit; Capex = $capitalSpending; EmbeddedSbc = $embeddedSbc
        RAndD = $operatingExpenses * $quarterRAndDShare
        SGandA = $operatingExpenses * (1 - $quarterRAndDShare)
        FullFiscalYearSales = $fullYearSales; FullFiscalYearCapex = $fullYearCapex
        TwelveMonthQuarters = $quarterTotals
    }
}

function Forecast($Case, [decimal]$Rate, [switch]$NoBorrowing, [switch]$HoldRatios) {
    $state = $valuationState.Clone()
    $lastBalance = Read-Balance $state
    $quarter = QuarterForecast $Case
    $baselineGrossMargin = $quarter.GrossProfit / (SumDecimals $quarter.SegmentSales)
    $sales = $quarter.SegmentSales.Clone()
    $commissionRates = @(NumberSeries $Case.Commission)
    $investmentRates = @(NumberSeries $Case.CapexRates)
    $normalGrossMargins = @(NumberSeries $Case.NormalGM)
    $charges = @(NumberSeries $Case.OperatingDrag)
    $researchRates = @(NumberSeries $Case.RAndD)
    $sellingRates = @(NumberSeries $Case.SGandA)
    $taxRates = @(NumberSeries $Case.Taxes)
    $depositBalances = @(NumberSeries $Case.DepositBalances)
    $annualVolumes = @($null, $null, $null, $null)
    $annualPrices = @($null, $null, $null, $null)
    $priceIndex = [decimal[]]@(1, 1, 1, 1)
    $normalPriceIndex = [decimal[]]@(1, 1, 1, 1)
    $guidedSegmentGPSpread = [decimal[]]@(-0.032, 0.023, 0.023, -0.025)
    for ($segment = 0; $segment -lt 4; $segment++) {
        $volumeRates = @(NumberSeries $bitGrowth[$segment])
        $priceRates = @(NumberSeries $basePrice[$segment])
        $volumeChanges = @(NumberSeries $Case.VolumeAdjustment[$segment])
        $priceChanges = @(NumberSeries $Case.PriceAdjustment[$segment])
        $annualVolumes[$segment] = [decimal[]]@(0, 0, 0, 0, 0, 0, 0, 0, 0)
        $annualPrices[$segment] = [decimal[]]@(0, 0, 0, 0, 0, 0, 0, 0, 0)
        for ($index = 0; $index -lt 9; $index++) {
            $annualVolumes[$segment][$index] = ($volumeRates[$index] + $volumeChanges[$index]) / 100
            $annualPrices[$segment][$index] = ($priceRates[$index] + $priceChanges[$index]) / 100
            $normalPriceIndex[$segment] *= (1 + $annualPrices[$segment][$index])
        }
    }

    $terminalReturn = $Rate
    if ($null -ne $Case.Return) { $terminalReturn = [decimal]$Case.Return }
    $discountFactor = [decimal]1
    $pv = [decimal]0
    $first = $null
    $lastSales = $filedRevenue
    $sbc = $quarter.EmbeddedSbc
    $schedule = [Collections.Generic.List[object]]::new()
    for ($year = 1; $year -le 10; $year++) {
        $index = $year - 2
        $openingDebt = $state.Debt
        $openingTaxes = $state.CurrentTaxes + $state.NoncurrentTaxes
        $openingDeposits = $state.Deposits
        $taxRate = $taxRates[$year - 1] / 100
        $currentTaxCredit = $modeledCreditUse[$year - 1]
        $costDrag = [decimal]0
        $chargedPatentExpense = [decimal]0.12
        if ($year -eq 5) { $chargedPatentExpense = [decimal]0.10 }
        if ($year -gt 5) { $chargedPatentExpense = [decimal]0 }
        if ($year -eq 1) {
            $grossProfit = $quarter.GrossProfit
            $research = $quarter.RAndD
            $selling = $quarter.SGandA
            $chargedPatentExpense = [decimal]0 # Already included in quarterly operating expenses.
            $capex = $quarter.Capex
        }
        else {
            $sbc *= (1 + $annualSbcGrowth)
            $grossProfit = [decimal]0
            for ($segment = 0; $segment -lt 4; $segment++) {
                $priceIndex[$segment] *= (1 + $annualPrices[$segment][$index])
                $sales[$segment] *= (1 + $annualPrices[$segment][$index]) * (1 + $annualVolumes[$segment][$index])
                $normal = $normalGrossMargins[$segment] / 100
                $scarcity = ($priceIndex[$segment] - $normalPriceIndex[$segment]) / (1 - $normalPriceIndex[$segment])
                $top = $baselineGrossMargin + $guidedSegmentGPSpread[$segment]
                $segmentMargin = $normal + $scarcity * ($top - $normal)
                $grossProfit += $sales[$segment] * $segmentMargin
            }
            $sales[4] *= (1 + $otherRevenueLongGrowth)
            $grossProfit += $sales[4] * [decimal]0.25
            $periodRevenue = SumDecimals $sales
            $costDrag = $periodRevenue * $charges[$index] / 100
            $grossProfit -= $costDrag
            $research = [math]::Max($periodRevenue * $researchRates[$index] / 100 * $researchRamp[$index], $quarter.RAndD)
            $selling = [math]::Max($periodRevenue * $sellingRates[$index] / 100 * $sellingRamp[$index], $quarter.SGandA)
            if ($year -lt 10) { $capex = $periodRevenue * $investmentRates[$index] / 100 }
            if ($HoldRatios) {
                $grossProfit = $first.GrossProfit / $first.Revenue * $periodRevenue
                $research = $first.RAndD / $first.Revenue * $periodRevenue
                $selling = $first.SGandA / $first.Revenue * $periodRevenue
                $chargedPatentExpense = [decimal]0
                $capex = $first.Capex / $first.Revenue * $periodRevenue
            }
        }

        $periodRevenue = SumDecimals $sales
        $costOfSales = $periodRevenue - $grossProfit
        $operatingIncome = $grossProfit - $research - $selling - $chargedPatentExpense
        $interest = $borrowingCost * $openingDebt
        if ($year -eq 1) { $capex -= $shareOfInterestEmbeddedInGuidedCapex * $interest }
        $incomeBeforeTax = $operatingIncome - $interest
        $taxExpense = [math]::Max([decimal]0, $incomeBeforeTax * $taxRate - $currentTaxCredit)
        $netIncome = $incomeBeforeTax - $taxExpense
        $otherReinvestment = $Case.OtherInvestment * $periodRevenue

        Set-WorkingAssets $state $periodRevenue $costOfSales ($year - 1)
        if ($year -eq 1) { $state.CurrentTaxes = [decimal]0 }
        if ($year -eq 2) { $state.NoncurrentTaxes = [decimal]0 }
        $state.Deposits = $depositBalances[$year - 1]
        if ($HoldRatios -and $year -gt 1) {
            foreach ($account in @('Cash','Receivables','Inventory','OtherCurrentAssets','Payables','OtherCurrentLiabilities')) {
                $state[$account] = $first.WorkingAccounts[$account] / $first.Revenue * $periodRevenue
            }
        }

        $balanceWithWorkingCapital = Read-Balance $state
        $workingInvestment = $balanceWithWorkingCapital.WorkingCapital - $lastBalance.WorkingCapital
        $oldConstructionCommission = $state.Construction * $commissionRates[$year - 1] / 100
        if ($year -eq 10 -and -not $HoldRatios) {
            # Solve for a P10 cash capex ratio whose extension reproduces the required P11 net investment.
            $netInvestmentAtGrowth = ($Case.G / $terminalReturn) * $operatingIncome * (1 - $taxRate)
            $annualWorkingCapitalAtGrowth = $balanceWithWorkingCapital.WorkingCapital * $Case.G / (1 + $Case.G)
            $existingAssetDepreciation = $depreciationRate * ($state.InService + $oldConstructionCommission / 2)
            $newAssetDepreciationPerDollar = $depreciationRate * $directInService / 2
            $capex = ($existingAssetDepreciation + $netInvestmentAtGrowth - $annualWorkingCapitalAtGrowth - $otherReinvestment) / (1 - $newAssetDepreciationPerDollar)
        }

        $commissioned = $oldConstructionCommission + $directInService * $capex
        $depreciation = $depreciationRate * ($state.InService + $commissioned / 2)
        if ($HoldRatios -and $year -gt 1) {
            $depreciation = $first.DandA / $first.Revenue * $periodRevenue
        }
        $state.InService += $commissioned - $depreciation
        $state.Construction += $capex - $commissioned
        $state.OtherAssets += $otherReinvestment
        $netInvestment = $capex - $depreciation + $workingInvestment + $otherReinvestment
        $borrowing = [decimal]0
        if (-not $NoBorrowing) { $borrowing = [math]::Max(-$openingDebt, $debtShare * $netInvestment) }
        $state.Debt += $borrowing
        $ownerCash = $netIncome - $netInvestment + $borrowing
        $balance = Read-Balance $state
        $retainedEquity = $lastBalance.Equity + $netIncome - $ownerCash
        if ([math]::Abs($balance.Equity - $retainedEquity) -gt [decimal]0.00000001 -or
            $state.InService -lt 0 -or $state.Construction -lt 0 -or $capex -lt 0) {
            throw "Balance or capital roll-forward failed for $($Case.Name) year $year."
        }
        $discountFactor *= (1 + $Rate)
        $periodPV = $ownerCash / $discountFactor
        $pv += $periodPV
        $row = [pscustomobject]@{
            Year = $year; End = $valuationDate.AddYears($year).ToString('yyyy-MM-dd')
            SegmentSales = $sales.Clone(); Revenue = $periodRevenue; Growth = ($periodRevenue / $lastSales - 1)
            GrossProfit = $grossProfit; GrossMargin = $grossProfit / $periodRevenue
            RAndD = $research; SGandA = $selling; Patent = $chargedPatentExpense; GrossCostDrag = $costDrag
            EBIT = $operatingIncome; Margin = $operatingIncome / $periodRevenue; SBC = $sbc
            Interest = $interest; Pretax = $incomeBeforeTax; Taxes = $taxExpense; TaxRate = $taxRate
            NetIncome = $netIncome; DandA = $depreciation; Capex = $capex; Other = $otherReinvestment
            WorkingInvestment = $workingInvestment; NetInvestment = $netInvestment
            Settlement = $openingTaxes - $state.CurrentTaxes - $state.NoncurrentTaxes
            ChangeInDeposits = $state.Deposits - $openingDeposits; Borrowing = $borrowing
            OwnerCash = $ownerCash; DiscountFactor = $discountFactor; DiscountedCash = $periodPV
            WorkingAccounts = $state.Clone(); CoreWorkingCapital = $balance.CoreWorkingCapital
            ClosingOpWC = $balance.WorkingCapital; Property = $balance.Property
            Assets = $balance.Assets; OpLiabilities = $balance.OperatingLiabilities
            Deposits = $state.Deposits; TaxPayable = $state.CurrentTaxes + $state.NoncurrentTaxes
            Debt = $state.Debt; Equity = $balance.Equity
        }
        if ($year -eq 1) { $first = $row }
        $schedule.Add($row)
        $lastBalance = $balance
        $lastSales = $periodRevenue
    }

    $yearTen = $schedule[9]
    $nextRevenue = $yearTen.Revenue * (1 + $Case.G)
    $nextEbit = $nextRevenue * $yearTen.Margin
    $nextOperatingProfitAfterTax = $nextEbit * (1 - $yearTen.TaxRate)
    $nextNetIncome = ($nextEbit - $yearTen.Debt * $borrowingCost) * (1 - $yearTen.TaxRate)
    $terminalReinvestment = $Case.G / $terminalReturn * $nextOperatingProfitAfterTax
    $terminalRatioInvestment = ($yearTen.Capex - $yearTen.DandA + $yearTen.Other) * (1 + $Case.G) + $yearTen.ClosingOpWC * $Case.G
    if (-not $HoldRatios -and [math]::Abs($terminalRatioInvestment - $terminalReinvestment) -gt [decimal]0.00000001) {
        throw "Terminal ratios do not reconcile for $($Case.Name)."
    }
    $terminalBorrowing = [decimal]0
    if (-not $NoBorrowing) { $terminalBorrowing = $terminalReinvestment * $debtShare }
    $terminalCash = $nextNetIncome - $terminalReinvestment + $terminalBorrowing
    $terminalValue = $terminalCash / ($Rate - $Case.G)
    $discountedTerminalValue = $terminalValue / $discountFactor
    $equityValue = $pv + $discountedTerminalValue + $excessAssets
    [pscustomobject]@{
        Schedule = $schedule; Quarter = $quarter; P11Revenue = $nextRevenue; P11EBIT = $nextEbit
        P11NOPAT = $nextOperatingProfitAfterTax; P11NI = $nextNetIncome
        P11NetInvestment = $terminalReinvestment; P11Borrowing = $terminalBorrowing; P11Cash = $terminalCash
        PVPeriodCash = $pv; TV = $terminalValue; PVTerminal = $discountedTerminalValue; Equity = $equityValue
        UnflooredPerShare = $equityValue / $dilutedShares
        ValuePerShare = [math]::Max([decimal]0, $equityValue) / $dilutedShares
        Return = $terminalReturn; ReinvestmentShare = $Case.G / $terminalReturn; G = $Case.G
    }
}

function Format-Number([decimal]$Value, [string]$Format = '0.00') {
    return $Value.ToString($Format, [Globalization.CultureInfo]::InvariantCulture)
}

function MarkdownRow([object[]]$Columns) {
    '| ' + ($Columns -join ' | ') + ' |'
}

# Verify exact decimal arithmetic before calculating the model.
$knownFactor = [decimal]1
for ($step = 1; $step -le 2; $step++) { $knownFactor *= ([decimal]1 + [decimal]0.10) }
if ([decimal]121 / $knownFactor -ne [decimal]100) { throw 'Decimal check failed.' }

$rate = $treasuryYield + $equityRiskPremium
$remainingQuarterFraction = [decimal]($guidedQuarterEnd - $valuationDate).TotalDays / [decimal]($guidedQuarterEnd - $filedDate).TotalDays
$elapsedQuarterFraction = 1 - $remainingQuarterFraction
$nextQuarterFraction = [decimal]($valuationDate.AddYears(1) - $nextFiscalYearStart).TotalDays / [decimal]($nextQuarterEnd - $nextFiscalYearStart).TotalDays
$filedOperatingCash = $filedRevenue * $capitalCashFloor
$filedTradeReceivables = $filedReceivables - $filedGrantReceivables
$filedTradePayables = $filedAccruedPayables - $filedCapexPayable - $filedCurrentTaxes
$otherOperatingAssets = $filedAssets - $filedCashAndMarketable - $filedRestrictedCash - $privateInvestments -
    $filedTradeReceivables - $filedInventory - $filedOtherCurrentAssets - $filedPpe
$otherOperatingLiabilities = ($filedAssets - $filedEquity) - $filedDebt - $filedTradePayables - $filedOtherCurrentLiabilities -
    $filedCapexPayable - $filedCurrentTaxes - $filedNoncurrentTaxes - $filedDeposits
$filedState = @{
    Cash = $filedOperatingCash; Receivables = $filedTradeReceivables; Inventory = $filedInventory
    OtherCurrentAssets = $filedOtherCurrentAssets; Payables = $filedTradePayables
    OtherCurrentLiabilities = $filedOtherCurrentLiabilities; InService = $filedPpe - $filedConstruction
    Construction = $filedConstruction; CurrentTaxes = $filedCurrentTaxes; NoncurrentTaxes = $filedNoncurrentTaxes
    Deposits = $filedDeposits; OtherAssets = $otherOperatingAssets; Debt = $filedDebt
}
$filedBalance = Read-Balance $filedState
$debtShare = $filedDebt / $filedBalance.InvestedCapital
$valuationState = $filedState.Clone()
$totalGuide = SumDecimals $quarterRevenue
$stubCogs = $totalGuide * (1 - $guidedGrossMargin)
$quarterEnding = $filedState.Clone()
Set-WorkingAssets $quarterEnding ($totalGuide * 4) ($stubCogs * 4) 0
foreach ($account in @('Cash','Receivables','Inventory','OtherCurrentAssets','Payables','OtherCurrentLiabilities')) {
    $valuationState[$account] += ($quarterEnding[$account] - $filedState[$account]) * $elapsedQuarterFraction
}
$valuationState.CurrentTaxes -= $stubCurrentTaxSettlement
$valuationState.Deposits += $stubDepositChange
$valuationState.Debt += $stubBorrowing
$stubInterest = $filedDebt * $borrowingCost * [decimal]($valuationDate - $filedDate).TotalDays / 365
$preValuationCapex = $guidedCashCapex * $elapsedQuarterFraction - $shareOfInterestEmbeddedInGuidedCapex * $stubInterest
$preValuationDepreciation = $quarterAssumedDandA * $elapsedQuarterFraction
$stubCommissioned = ($filedConstruction * [decimal]0.07 + $guidedCashCapex * $directInService) * $elapsedQuarterFraction
$valuationState.InService += $stubCommissioned - $preValuationDepreciation
$valuationState.Construction += $preValuationCapex - $stubCommissioned
$valuationBalance = Read-Balance $valuationState
$stubOperatingIncome = ($totalGuide * $guidedGrossMargin - $guidedOperatingExpenses) * $elapsedQuarterFraction
$stubPretax = $stubOperatingIncome + $quarterPretaxInterestIncome * $elapsedQuarterFraction - $stubInterest
$stubIncome = $stubPretax * (1 - $guidedTax)
$stubInvestment = $valuationBalance.WorkingCapital - $filedBalance.WorkingCapital + $preValuationCapex - $preValuationDepreciation
$dividend = $declaredDividendPerShare * $octoberBasicShares
$openingLiquidFunds = $filedCashAndMarketable - $filedOperatingCash + $stubIncome - $stubInvestment + $stubBorrowing - $dividend + $valuationState.Cash
$excessAssets = $openingLiquidFunds - $valuationState.Cash - $foreignLiquidityReserve + $privateInvestments

$distributionGross = $distressCash + $distressReceivables + $distressInventory + $distressPlantAndIP
$distributionClaims = $distressAdministration + $distressSecuredAndLeaseClaims + $distressUnsecuredFunding + $distressTaxesDepositsAndTradeClaims
$restructuringFactor = [decimal]1
for ($period = 1; $period -le $restructuringPeriod; $period++) { $restructuringFactor *= (1 + $rate) }
$restructuringUnfloored = ($distributionGross - $distributionClaims) / $restructuringFactor / $dilutedShares
$restructuringValue = [math]::Max([decimal]0, $restructuringUnfloored)
$weightedValue = $restructuringProbability * $restructuringValue
$weightedEquity = [decimal]0
$probabilityTotal = $restructuringProbability
$baseValuations = [ordered]@{}
$sensitivityRows = [Collections.Generic.List[string]]::new()
$outcomeRows = [Collections.Generic.List[string]]::new()
$persistenceRows = [Collections.Generic.List[string]]::new()

'Decimal check: 121 over (1.10)^2 = 100'
[pscustomobject]@{
    R = $rate; Leverage = $debtShare; FiledInvestedCapital = $filedBalance.InvestedCapital
    OtherOperatingAssets = $otherOperatingAssets; OtherOperatingLiabilities = $otherOperatingLiabilities
    StubNetIncome = $stubIncome; StubCapex = $preValuationCapex; StubDandA = $preValuationDepreciation
    StubWorkingInvestment = $valuationBalance.WorkingCapital - $filedBalance.WorkingCapital
    StubNetInvestment = $stubInvestment; InterimDividend = $dividend; EstimatedLiquidFunds = $openingLiquidFunds
    OperatingCash = $valuationState.Cash; ExcessAssets = $excessAssets
    FiledCoreWorkingCapital = $filedBalance.CoreWorkingCapital; OpeningCoreWorkingCapital = $valuationBalance.CoreWorkingCapital
    OpeningWorkingCapital = $valuationBalance.WorkingCapital; OpeningPpe = $valuationBalance.Property
    OpeningAssets = $valuationBalance.Assets; OpeningOperatingLiabilities = $valuationBalance.OperatingLiabilities
    OpeningDebt = $valuationState.Debt; OpeningEquity = $valuationBalance.Equity
} | Format-List | Out-String -Width 200

foreach ($id in $cases.Keys) {
    $case = $cases[$id]
    $base = Forecast $case $rate
    $minus = Forecast $case ($rate - [decimal]0.01)
    $plus = Forecast $case ($rate + [decimal]0.01)
    $noBorrowing = Forecast $case $rate -NoBorrowing
    $fixed = Forecast $case $rate -HoldRatios
    $baseValuations[$id] = $base
    $probabilityTotal += $case.Probability
    $weightedValue += $base.ValuePerShare * $case.Probability
    $weightedEquity += [math]::Max([decimal]0, $base.Equity) * $case.Probability
    $ten = $base.Schedule[9]
    $persistenceRows.Add((MarkdownRow @($id,(Format-Number $ten.Margin '0.00%'),(Format-Number $base.Return '0.00%'),(Format-Number $base.ReinvestmentShare '0.00%'),(Format-Number $ten.Growth '0.00%'),(Format-Number ($ten.Capex / $ten.Revenue) '0.00%'))))
    $sensitivityRows.Add((MarkdownRow @($id,(Format-Number $minus.ValuePerShare),(Format-Number $plus.ValuePerShare),(Format-Number $noBorrowing.ValuePerShare),(Format-Number $fixed.ValuePerShare))))
    $outcomeRows.Add((MarkdownRow @($id,$case.Name,(Format-Number $case.Probability),(Format-Number $base.UnflooredPerShare),(Format-Number $base.ValuePerShare))))
    "### $id | $($case.Name)"
    if ($Markdown) {
        '| P | Segment sales CMBU/CDBU/MCBU/AEBU/Other | Revenue | GM % | Opex R&D/SG&A/license | EBIT | Interest | Tax | Net income |'
        '|---:|---|---:|---:|---|---:|---:|---:|---:|'
        foreach ($row in $base.Schedule) {
            $segmentDisplay = ($row.SegmentSales | ForEach-Object { Format-Number $_ }) -join '/'
            $opexDisplay = ($row.RAndD, $row.SGandA, $row.Patent | ForEach-Object { Format-Number $_ }) -join '/'
            MarkdownRow @($row.Year,$segmentDisplay,(Format-Number $row.Revenue),(Format-Number ($row.GrossMargin * 100)),$opexDisplay,(Format-Number $row.EBIT),(Format-Number $row.Interest),(Format-Number $row.Taxes),(Format-Number $row.NetIncome))
        }
        '| P | D&A/capex/WC investment/other/net borrowing | Owner cash | PV owner cash | Core WC/PP&E/deposits/tax payable | Assets/op. liabilities/debt/op. equity |'
        '|---:|---|---:|---:|---|---|'
        foreach ($row in $base.Schedule) {
            $cashInputs = ($row.DandA, $row.Capex, $row.WorkingInvestment, $row.Other, $row.Borrowing | ForEach-Object { Format-Number $_ }) -join '/'
            $operatingBalances = ($row.CoreWorkingCapital, $row.Property, $row.Deposits, $row.TaxPayable | ForEach-Object { Format-Number $_ }) -join '/'
            $balanceSummary = ($row.Assets, $row.OpLiabilities, $row.Debt, $row.Equity | ForEach-Object { Format-Number $_ }) -join '/'
            MarkdownRow @($row.Year,$cashInputs,(Format-Number $row.OwnerCash),(Format-Number $row.DiscountedCash),$operatingBalances,$balanceSummary)
        }
        'SBC memo, already charged: ' + (($base.Schedule | ForEach-Object { Format-Number $_.SBC }) -join ', ')
    }
    $base | Select-Object -Property P11Revenue,P11EBIT,P11NOPAT,P11NI,P11NetInvestment,P11Borrowing,P11Cash,PVPeriodCash,TV,PVTerminal,Equity,UnflooredPerShare,ValuePerShare,Return,ReinvestmentShare,G | Format-List | Out-String -Width 200
    'Quarter revenues: ' + (($base.Quarter.TwelveMonthQuarters | ForEach-Object { Format-Number $_ }) -join ', ')
    'FY27 sales and capex: ' + (Format-Number $base.Quarter.FullFiscalYearSales) + ', ' + (Format-Number $base.Quarter.FullFiscalYearCapex)
}
if ($probabilityTotal -ne [decimal]1) { throw 'Probabilities must sum to one.' }
$outcomeRows.Add((MarkdownRow @('F','Financial restructuring',(Format-Number $restructuringProbability),(Format-Number $restructuringUnfloored),(Format-Number $restructuringValue))))
"F gross assets $distributionGross; claims $distributionClaims; residual $($distributionGross - $distributionClaims)"
'Persistence outputs (ID, margin, return, reinvestment rate, P10 growth, P10 capex/revenue)'
$persistenceRows
'Sensitivities (ID, discount rate minus 100 bp, discount rate plus 100 bp, no net borrowing, fixed P1 ratios)'
$sensitivityRows
'Outcome values (ID, name, probability, unfloored, floored)'
$outcomeRows
"Weighted value: $(Format-Number $weightedValue)"
"Weighted value at the alternative diluted share count: $(Format-Number ($weightedEquity / $alternativeShares))"
