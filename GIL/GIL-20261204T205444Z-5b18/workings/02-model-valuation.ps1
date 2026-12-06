param(
    [string]$Assumption = '',
    [decimal]$Override,
    [switch]$WriteSchedules
)

$ErrorActionPreference = 'Stop'

# Published Treasury and implied equity premium. Dates are documented in the model notes.
$treasury = 0.0508d
$equityPremium = 0.0462d
$rate = $treasury + $equityPremium
$shares = 186.837581d
$points = [ordered]@{
    TerminalGrowth = @(0.025d, 0.015d, 0.031d)
    TerminalReturn = @(0.130d, 0.107d, 0.165d)
    RetainedSynergy = @(120d, 45d, 180d)
    UnitPricing = @(0d, -0.007d, 0.006d)
    RetailPlacement = @(1d, 0.45d, 1.45d)
    WholesaleUnitGrowth = @(0d, -0.016d, 0.013d)
    GrossLandedCost = @(0d, -0.016d, 0.025d)
    CottonCarry = @(0.008d, 0d, 0.016d)
    FixedOverhead = @(0d, -0.011d, 0.013d)
    OperatingTax = @(0.18d, 0.15d, 0.23d)
    NetTradeCapital = @(0d, -0.043d, 0.050d)
    CashCapex = @(0d, -0.005d, 0.012d)
    DebtCost = @(0.055d, 0.048d, 0.069d)
    CycleDepth = @(1d, 0.89d, 1.19d)
    RefundCollection = @(14d, 0d, 16d)
    DisposalNet = @(475d, 440d, 490d)
    CashSweep = @(60d, 0d, 78d)
    MinCash = @(140d, 100d, 190d)
    ResetLegalCash = @(100d, 25d, 250d)
}

# USD millions except net price per piece, rates, and periods. Wholesale/Retail opening prices
# are mix judgments used to scale indexed volume, not claimed company unit disclosures.
$wholesalePrice = 3.65d
$retailPrice = 3.05d
$fy26Sales = 5450d
$ytd26Sales = 4215.067d
$fy26AdjustedMargin = 0.20d
$ytd26AdjustedEbit = 915.4d
$ytd26Capex = 78.495d
$fy26CapexRate = 0.03d
$remainingGrossTariffRefund = 18d
$pendingDividend = 185.203126d * 0.249d
$historical24AdjustedEbit = 695.6d
$historical23EquityAndDebt = 1957.457d + 985d
$historical24EquityAndDebt = 1456.651d + 1535.870d
$wholesaleStubMix = 0.48d
$quarterStub = 30d / 98d
$nextFySlice = 335d / 364d
$cashAtSep = 249.908d
$debtAtSep = 3980.813d - 3.9d
$nonCoreProperty = 46.712d
$propertyProceeds = 35d
$sepAr = 1004.899d
$sepInventory = 2068.292d
$sepOtherCurrent = 215.628d
$sepPayables = 1156.257d
$sepOwnedPpe = 1308.420d
$sepAcquiredAndOtherIntangible = 2983.727d
$sepGoodwill = 857.264d
$sepOtherOperatingNet = 3.094d + 35.462d + 88.676d - 27.415d - 367.213d - 103.621d - 37.069d
$preDateInventoryRelease = 30d
$preDateOwnedCapexNetDa = -8d
$baseTaxCredits = @(10d, 7d, 4d, 2d, 0d, 0d, 0d, 0d, 0d, 0d)
$pensionCatchUp = @(6d, 6d, 6d, 6d, 6d, 0d, 0d, 0d, 0d, 0d)
$leaseRent = 0.013d
$factoringFee = 0.0058d
$stockComp = 0.0075d
$normalCostInflation = @(0.012d, 0.012d, 0.012d, 0.012d, 0.012d, 0.012d, 0.012d, 0.012d, 0.012d)
$cycleReserve = @(0d, 0d, 0d, 0d, 0d, 0d, 0d, 0.004d, 0.009d, 0.015d)
$scenarios = @(
    @{
        Id = 'A'; Name = 'Integrated Basics'; Probability = 0.45d; Moat = $true
        FY27W = 2670d; FY27R = 2830d
        WVolume = @(0.045d,0.025d,0.023d,0.019d,0.010d,0.010d,0.010d,0.010d,0.010d)
        RVolume = @(0.050d,0.030d,0.028d,0.024d,0.018d,0.016d,0.016d,0.014d,0.011d)
        WPrice = 0.014d; RPrice = 0.013d; Marketing = 0d
        Synergy = @(0.32d,0.73d,1d,1d,0.97d,0.94d,0.85d,0.92d,0.92d,0.92d)
        ConversionPressure = @(0d,0d,0d,0d,0d,0d,0d,0d,0d,0d)
        CashTransition = @(40d,22d,8d,0d,0d,0d,0d,0d,0d,0d)
        Capex = @(0.024d,0.036d,0.034d,0.031d,0.030d,0.030d,0.023d,0.030d,0.033d,0.032d)
        TaxOffset = 0d; CreditSpread = 0d; ArAdjustment = 0d
        Target5 = 6200d; Target10 = 7000d
    },
    @{
        Id = 'B'; Name = 'Retail Share Gains'; Probability = 0.20d; Moat = $true
        FY27W = 2780d; FY27R = 3000d
        WVolume = @(0.043d,0.042d,0.032d,0.026d,0.021d,0.019d,0.017d,0.015d,0.014d)
        RVolume = @(0.085d,0.075d,0.060d,0.050d,0.045d,0.041d,0.037d,0.032d,0.027d)
        WPrice = 0.017d; RPrice = 0.016d; Marketing = 0.010d
        Synergy = @(0.37d,0.83d,1.15d,1.18d,1.17d,1.15d,1.04d,1.12d,1.12d,1.12d)
        ConversionPressure = @(0d,-0.002d,-0.003d,-0.004d,-0.005d,-0.006d,-0.006d,-0.007d,-0.007d,-0.007d)
        CashTransition = @(42d,23d,9d,0d,0d,0d,0d,0d,0d,0d)
        Capex = @(0.030d,0.047d,0.044d,0.042d,0.040d,0.039d,0.028d,0.037d,0.039d,0.036d)
        TaxOffset = 0.008d; CreditSpread = -0.002d; ArAdjustment = 0.006d
        Target5 = 7300d; Target10 = 9200d
    },
    @{
        Id = 'C'; Name = 'Cost Parity'; Probability = 0.15d; Moat = $false
        FY27W = 2540d; FY27R = 2750d
        WVolume = @(-0.010d,-0.018d,-0.010d,0d,0.010d,0.008d,0.006d,0.006d,0.006d)
        RVolume = @(0.004d,0.004d,0.006d,0.007d,0.008d,0.008d,0.008d,0.008d,0.008d)
        WPrice = 0.004d; RPrice = 0.007d; Marketing = -0.003d
        Synergy = @(0.20d,0.25d,0.18d,0.08d,0d,0d,0d,0d,0d,0d)
        ConversionPressure = @(0.003d,0.007d,0.013d,0.017d,0.018d,0.018d,0.018d,0.017d,0.017d,0.017d)
        CashTransition = @(50d,40d,22d,14d,0d,0d,0d,0d,0d,0d)
        Capex = @(0.023d,0.028d,0.024d,0.024d,0.024d,0.024d,0.020d,0.024d,0.026d,0.026d)
        TaxOffset = 0.013d; CreditSpread = 0.012d; ArAdjustment = 0.005d
        Target5 = 5200d; Target10 = 5600d
    },
    @{
        Id = 'D'; Name = 'Distributor Reset'; Probability = 0.15d; Moat = $true
        FY27W = 2340d; FY27R = 2790d
        WVolume = @(-0.060d,0.034d,0.035d,0.030d,0.018d,0.015d,0.015d,0.012d,0.010d)
        RVolume = @(0.047d,0.030d,0.028d,0.024d,0.018d,0.016d,0.016d,0.014d,0.011d)
        WPrice = 0.009d; RPrice = 0.013d; Marketing = 0d
        Synergy = @(0.27d,0.55d,0.73d,0.78d,0.79d,0.80d,0.72d,0.78d,0.78d,0.78d)
        ConversionPressure = @(0.008d,0.011d,0.009d,0.006d,0.004d,0.004d,0.004d,0.004d,0.004d,0.004d)
        CashTransition = @(45d,25d,9d,0d,0d,0d,0d,0d,0d,0d)
        Capex = @(0.023d,0.030d,0.029d,0.028d,0.028d,0.028d,0.021d,0.028d,0.031d,0.030d)
        TaxOffset = 0.004d; CreditSpread = 0.007d; ArAdjustment = 0.010d
        Target5 = 5600d; Target10 = 6500d
    }
)
$distress = @{
    Id = 'E'; Name = 'Distressed Restructuring'; Probability = 0.05d; Period = 2
    ReceivableRecovery = 0.75d; InventoryRecovery = 0.47d
    OwnedPpeRecovery = 0.60d; BrandAndCustomerAssets = 1100d
    PriorityClaims = 1250d; DistressAndSaleCosts = 160d; DrawsBeforeFailure = 300d
}

function Get-Inputs {
    $inputs = @{}
    foreach ($name in $points.Keys) { $inputs[$name] = $points[$name][0] }
    return $inputs
}

function Get-Opening($inputs) {
    $reportedWorkingCapital = $sepAr + $sepInventory + $sepOtherCurrent - $sepPayables
    $longAssets = $sepOwnedPpe + $sepAcquiredAndOtherIntangible + $sepGoodwill
    $latestInvested = $inputs.MinCash + $reportedWorkingCapital + $longAssets + $sepOtherOperatingNet
    $workingCapital = $reportedWorkingCapital - $preDateInventoryRelease
    $longAssets += $preDateOwnedCapexNetDa
    $invested = $inputs.MinCash + $workingCapital + $longAssets + $sepOtherOperatingNet
    $debt = $debtAtSep - $inputs.DisposalNet - $inputs.CashSweep
    return @{
        L = $debtAtSep / $latestInvested; LatestInvested = $latestInvested
        Debt = $debt; NetOperatingCapital = $invested; Equity = $invested - $debt
        AR = $sepAr; Inventory = $sepInventory - $preDateInventoryRelease
        Prepaids = $sepOtherCurrent; AP = $sepPayables
        NWC = $workingCapital; LongAssets = $longAssets; Other = $sepOtherOperatingNet
        Excess = ($cashAtSep - $inputs.MinCash) + $propertyProceeds + $inputs.RefundCollection - $pendingDividend
    }
}

function Get-ChannelStart($case, $inputs) {
    $stubSales = ($fy26Sales - $ytd26Sales) * $quarterStub
    $nextYearRetail = $case.FY27R
    if ($case.Id -eq 'B') {
        $nextYearRetail = $scenarios[0].FY27R + ($case.FY27R - $scenarios[0].FY27R) * $inputs.RetailPlacement
    }
    return @{
        W = $stubSales * $wholesaleStubMix + $case.FY27W * $nextFySlice
        R = $stubSales * (1d - $wholesaleStubMix) + $nextYearRetail * $nextFySlice
    }
}

function Get-CaseValue($case, $inputs, [decimal]$discount, [string]$mode = 'Base') {
    $opening = Get-Opening $inputs
    $start = Get-ChannelStart $case $inputs
    $g = $inputs.TerminalGrowth
    if ($g -ge $discount) { throw 'Terminal growth must be lower than the discount rate.' }
    $return = $discount
    if ($case.Moat) { $return = $inputs.TerminalReturn }
    $taxRate = $inputs.OperatingTax + $case.TaxOffset
    $workingCapital = $opening.NWC
    $longAssets = $opening.LongAssets
    $otherAssets = $opening.Other
    $debt = $opening.Debt
    $equity = $opening.Equity
    $discountDenominator = 1d
    $presentCashFlows = 0d
    $normalWUnits = $start.W / $wholesalePrice
    $normalRUnits = $start.R / $retailPrice
    $normalWPrice = $wholesalePrice
    $normalRPrice = $retailPrice
    $unitCostIndex = 1d
    $records = @()

    for ($year = 1; $year -le 10; $year++) {
        $i = $year - 1
        if ($year -gt 1) {
            $retailGrowth = $case.RVolume[$i - 1]
            if ($case.Id -eq 'B') {
                $matureRate = $scenarios[0].RVolume[$i - 1]
                $retailGrowth = $matureRate + ($retailGrowth - $matureRate) * $inputs.RetailPlacement
            }
            $normalWUnits *= 1d + $case.WVolume[$i - 1] + $inputs.WholesaleUnitGrowth
            $normalRUnits *= 1d + $retailGrowth
            $normalWPrice *= 1d + $case.WPrice + $inputs.UnitPricing
            $normalRPrice *= 1d + $case.RPrice + $inputs.UnitPricing
            $unitCostIndex *= 1d + $normalCostInflation[$i - 1]
        }
        $normalW = $normalWPrice * $normalWUnits
        $normalR = $normalRPrice * $normalRUnits
        $normalSales = $normalW + $normalR
        $wPrice = $normalWPrice
        $rPrice = $normalRPrice
        $wRevenue = $normalW
        $rRevenue = $normalR
        $cycleAllowance = 0d
        $inventoryStress = 0d
        if ($year -eq 7) {
            $wRevenue = $preCycleW * (1d - 0.32d * $inputs.CycleDepth)
            $rRevenue = $preCycleR * (1d - 0.14d * $inputs.CycleDepth)
            $wPrice = $preCycleWPrice * (1d - 0.058d * $inputs.CycleDepth)
            $rPrice = $preCycleRPrice * (1d - 0.058d * $inputs.CycleDepth)
            $troughW = $wRevenue
            $troughR = $rRevenue
            $cycleAllowance = 0.029d * $inputs.CycleDepth
            $inventoryStress = 0.035d
        }
        if ($year -eq 8) {
            $wRevenue = $troughW + 0.60d * ($normalW - $troughW)
            $rRevenue = $troughR + 0.60d * ($normalR - $troughR)
            $wPrice *= 0.982d
            $rPrice *= 0.982d
            $cycleAllowance = 0.007d
            $inventoryStress = 0.010d
        }
        if ($year -eq 6) {
            $preCycleW = $wRevenue; $preCycleR = $rRevenue
            $preCycleWPrice = $wPrice; $preCycleRPrice = $rPrice
        }
        $sales = $wRevenue + $rRevenue
        $wUnits = $wRevenue / $wPrice
        $rUnits = $rRevenue / $rPrice
        $wCostBase = $wUnits * $wholesalePrice * $unitCostIndex
        $rCostBase = $rUnits * $retailPrice * $unitCostIndex
        $fiber = 0.155d * $wCostBase + 0.136d * $rCostBase
        if ($year -le 2) {
            # Cotton reprices through contracted purchases and the inventory cost lag.
            $fiber += $inputs.CottonCarry / $year * ($wCostBase + $rCostBase)
        }
        $conversionRate = $case.ConversionPressure[$i] + $inputs.GrossLandedCost
        $conversion = (0.298d + $conversionRate) * $wCostBase + (0.312d + $conversionRate) * $rCostBase
        $distributionAndDuty = 0.088d * $wCostBase + 0.102d * $rCostBase
        $factory = (0.122d + $inputs.FixedOverhead) * $normalSales
        $rent = $leaseRent * $normalSales
        $grossProfit = $sales - $fiber - $conversion - $distributionAndDuty - $factory - $rent - ($cycleAllowance * $sales)
        $sga = 0.057d * $normalSales + 0.068d * $wRevenue + (0.102d + $case.Marketing) * $rRevenue
        $sbc = $sales * $stockComp
        $synergy = $inputs.RetainedSynergy * $case.Synergy[$i]
        $reserveCost = $cycleReserve[$i] * $normalSales
        $provision = 0d
        if ($case.Id -eq 'D') {
            if ($year -eq 1) { $provision = 0.60d * $inputs.ResetLegalCash }
            if ($year -eq 2) { $provision = 0.40d * $inputs.ResetLegalCash }
        }
        $ebit = $grossProfit - $sga - $sbc - $factoringFee * $sales + $synergy - $reserveCost
        $stubMarginAdjustment = 0d
        if ($year -eq 1) {
            $q4Sales = $fy26Sales - $ytd26Sales
            $adjustedQ4BeforeRefund = $fy26Sales * $fy26AdjustedMargin - $ytd26AdjustedEbit - $remainingGrossTariffRefund
            $stubMargin = $adjustedQ4BeforeRefund / $q4Sales
            $stubMarginAdjustment = ($stubMargin - $ebit / $sales) * $q4Sales * $quarterStub
            $ebit += $stubMarginAdjustment
        }
        $wArPenalty = $case.ArAdjustment
        if ($case.Id -eq 'D' -and $year -le 2) { $wArPenalty += 0.035d }
        $ar = (0.160d + $wArPenalty + $inputs.NetTradeCapital) * $wRevenue + (0.190d + $inputs.NetTradeCapital) * $rRevenue
        $inventory = (0.302d + $inventoryStress) * $wRevenue + (0.402d + $inventoryStress) * $rRevenue
        $prepaids = 0.030d * $sales
        $payables = 0.198d * $sales
        $capitalUse = $ar + $inventory + $prepaids - $payables
        $ownedDepRate = 0.0255d
        $acquiredAmortization = @(44d,42d,38d,33d,27d,22d,17d,12d,8d,4d)[$i]
        $da = $ownedDepRate * $normalSales + $acquiredAmortization
        if ($year -ge 9) { $da = 0.026d * $sales }
        $capex = ($case.Capex[$i] + $inputs.CashCapex) * $sales
        if ($year -eq 1) {
            $stubSales = ($fy26Sales - $ytd26Sales) * $quarterStub
            $stubCapex = ($fy26Sales * $fy26CapexRate - $ytd26Capex) * $quarterStub
            $capex = $stubCapex + ($case.Capex[$i] + $inputs.CashCapex) * ($sales - $stubSales)
        }
        if ($year -ge 9) {
            # Let the capex rate converge to the level required by the perpetuity.
            $steadyWC = $capitalUse * $g / (1d + $g)
            $steadyNetInvestment = $g / $return * $ebit * (1d - $taxRate)
            $steadyCapex = $da + $steadyNetInvestment - $steadyWC
            $convergence = @(0.55d, 1d)[$year - 9]
            $capex += $convergence * ($steadyCapex - $capex)
        }
        if ($year -eq 6) {
            $beforeFade = @{
                Margin = $ebit / $sales; DA = $da / $sales; Capex = $capex / $sales
                AR = $ar / $sales; Inventory = $inventory / $sales
                Prepaids = $prepaids / $sales; AP = $payables / $sales
            }
        }
        if ($mode -eq 'Hold' -and $year -ge 7) {
            $ebit = $beforeFade.Margin * $sales
            $da = $beforeFade.DA * $sales
            $capex = $beforeFade.Capex * $sales
            $ar = $beforeFade.AR * $sales
            $inventory = $beforeFade.Inventory * $sales
            $prepaids = $beforeFade.Prepaids * $sales
            $payables = $beforeFade.AP * $sales
            $capitalUse = $ar + $inventory + $prepaids - $payables
        }
        $borrowingRate = $inputs.DebtCost + $case.CreditSpread
        $interest = $debt * $borrowingRate
        $beforeTax = $ebit - $interest
        $tax = [math]::Max(0d, $beforeTax * $taxRate - $baseTaxCredits[$i])
        $netIncome = $beforeTax - $tax
        $workingCapitalInvestment = $capitalUse - $workingCapital
        $other = $pensionCatchUp[$i]
        $investment = $capex - $da + $workingCapitalInvestment + $other
        $newDebt = $investment * $opening.L
        if ($mode -eq 'NoDebt') { $newDebt = [math]::Min(0d, $newDebt) }
        $cashClaims = $case.CashTransition[$i] + $provision
        $adjustedCashIncome = $netIncome - $cashClaims
        $cashFlow = $adjustedCashIncome - $investment + $newDebt
        $discountDenominator *= 1d + $discount
        $presentCashFlows += $cashFlow / $discountDenominator

        $debt += $newDebt
        $equity += $adjustedCashIncome - $cashFlow
        $longAssets += $capex - $da
        $otherAssets += $other
        $workingCapital = $capitalUse
        $invested = $inputs.MinCash + $longAssets + $otherAssets + $workingCapital
        if ([math]::Abs($debt + $equity - $invested) -gt 0.000001d) { throw "Failed balance check: $($case.Id), year $year" }
        $records += [pscustomobject][ordered]@{
            ID = $case.Id; P = $year; WUnits = $wUnits; WPrice = $wPrice; Wholesale = $wRevenue
            RUnits = $rUnits; RPrice = $rPrice; Retail = $rRevenue; Sales = $sales
            Fiber = $fiber; Conversion = $conversion; DistributionDuty = $distributionAndDuty
            Factory = $factory; Rent = $rent; CycleAllowance = $cycleAllowance * $sales
            GrossProfit = $grossProfit; SGA = $sga; SBC = $sbc; Factoring = $factoringFee * $sales
            Synergy = $synergy; Reserve = $reserveCost; StubMarginAdjustment = $stubMarginAdjustment
            EBIT = $ebit; Margin = $ebit / $sales
            Interest = $interest; Tax = $tax; NetIncome = $netIncome; CashClaims = $cashClaims
            NormalizedCashIncome = $adjustedCashIncome; DA = $da; Capex = $capex
            WCInvestment = $workingCapitalInvestment; OtherInvestment = $other; NetInvestment = $investment
            Borrowing = $newDebt; FCFE = $cashFlow; PV = $cashFlow / $discountDenominator
            Cash = $inputs.MinCash; AR = $ar; Inventory = $inventory; Prepaids = $prepaids; AP = $payables
            NWC = $workingCapital; LongAssets = $longAssets; OtherNet = $otherAssets
            Invested = $invested; Debt = $debt; Equity = $equity
        }
    }
    $last = $records[9]
    $terminalRevenue = $last.Sales * (1d + $g)
    $terminalEbit = $terminalRevenue * $last.Margin
    $terminalInterest = $last.Debt * $borrowingRate
    $terminalTax = [math]::Max(0d, ($terminalEbit - $terminalInterest) * $taxRate)
    $terminalNI = $terminalEbit - $terminalInterest - $terminalTax
    $terminalNopat = $terminalEbit * (1d - $taxRate)
    $netReinvestment = $g / $return * $terminalNopat
    $terminalBorrowing = $opening.L * $netReinvestment
    if ($mode -eq 'NoDebt') { $terminalBorrowing = 0d }
    $terminalCashFlow = $terminalNI - $netReinvestment + $terminalBorrowing
    $terminalValue = $terminalCashFlow / ($discount - $g)
    $terminalDA = $last.DA * (1d + $g)
    $terminalWC = $last.NWC * $g
    $terminalCapex = $terminalDA + $netReinvestment - $terminalWC
    $presentTerminal = $terminalValue / $discountDenominator
    $raw = ($presentCashFlows + $presentTerminal + $opening.Excess) / $shares
    return [pscustomobject]@{
        ID = $case.Id; Name = $case.Name; Probability = $case.Probability; Raw = $raw
        Price = [math]::Max(0d,$raw); Records = $records; PreFade = $beforeFade
        PVSchedules = $presentCashFlows; PVTerminal = $presentTerminal; TerminalValue = $terminalValue
        TerminalRevenue = $terminalRevenue; TerminalEBIT = $terminalEbit; TerminalInterest = $terminalInterest
        TerminalTax = $terminalTax; TerminalNI = $terminalNI; TerminalNOPAT = $terminalNopat
        TerminalInvest = $netReinvestment; TerminalDebt = $terminalBorrowing; TerminalFCFE = $terminalCashFlow
        TerminalDA = $terminalDA; TerminalWC = $terminalWC; TerminalCapex = $terminalCapex
        Return = $return; ReinvestShare = $g / $return; LastGrowth = $last.Sales / $records[8].Sales - 1d
        Size5Gap = $records[4].Sales / $case.Target5 - 1d; Size10Gap = $last.Sales / $case.Target10 - 1d
    }
}

function Get-DistressValue($inputs, [decimal]$discount) {
    $opening = Get-Opening $inputs
    $gross = ($cashAtSep - $pendingDividend) + $opening.AR * $distress.ReceivableRecovery +
        $opening.Inventory * $distress.InventoryRecovery + $sepOwnedPpe * $distress.OwnedPpeRecovery +
        $distress.BrandAndCustomerAssets + $propertyProceeds
    $debt = $opening.Debt + $distress.DrawsBeforeFailure
    $residual = $gross - $debt - $distress.PriorityClaims - $distress.DistressAndSaleCosts
    $denominator = 1d
    for ($period=0; $period -lt $distress.Period; $period++) { $denominator *= 1d + $discount }
    $raw = $residual / ($denominator * $shares)
    return [pscustomobject]@{
        ID = $distress.Id; Name = $distress.Name; Probability = $distress.Probability
        Raw = $raw; Price = [math]::Max(0d,$raw); Gross = $gross; Debt = $debt; Residual = $residual
    }
}

function Get-Portfolio($inputs, [decimal]$discount, [string]$mode = 'Base') {
    foreach ($case in $scenarios) { Get-CaseValue $case $inputs $discount $mode }
    Get-DistressValue $inputs $discount
}

function Get-WeightedValue($portfolio) {
    $value = 0d
    foreach ($item in $portfolio) { $value += $item.Probability * $item.Price }
    return $value
}

# Test a known two-period present value and enforce portfolio and book-balance identities.
if (121d / (1.1d * 1.1d) -ne 100d) { throw 'Decimal present-value check failed.' }
$inputs = Get-Inputs
if ($Assumption) {
    if (-not $inputs.ContainsKey($Assumption)) { throw "Unknown assumption: $Assumption" }
    $inputs[$Assumption] = $Override
}
$portfolio = @(Get-Portfolio $inputs $rate)
$probability = 0d
foreach ($item in $portfolio) { $probability += $item.Probability }
if ($probability -ne 1d) { throw 'Probabilities must equal one.' }
$opening = Get-Opening $inputs
'r={0:P2}  L={1:P4}  September operating IC={2:N3}  opening debt={3:N3}  opening capital={4:N3}  opening excess={5:N3}' -f $rate,$opening.L,$opening.LatestInvested,$opening.Debt,$opening.NetOperatingCapital,$opening.Excess
$pastRoic = $historical24AdjustedEbit * (1d - $points.OperatingTax[0]) / (($historical23EquityAndDebt + $historical24EquityAndDebt) / 2d)
'FY24 adjusted gross-capital ROIC check = {0:P2}' -f $pastRoic
$portfolio | Select-Object ID,Probability,Raw,Price,PVSchedules,PVTerminal,LastGrowth,Size5Gap,Size10Gap | Format-Table
'Weighted = {0:N4}' -f (Get-WeightedValue $portfolio)

if (-not $Assumption) {
    $minus = @(Get-Portfolio $inputs ($rate - 0.01d))
    $plus = @(Get-Portfolio $inputs ($rate + 0.01d))
    $noDebt = @(Get-Portfolio $inputs $rate 'NoDebt')
    $held = @(Get-Portfolio $inputs $rate 'Hold')
    $sensitivities = for ($n=0; $n -lt $portfolio.Count; $n++) {
        [pscustomobject]@{
            ID = $portfolio[$n].ID; Minus100 = $minus[$n].Price; Plus100 = $plus[$n].Price
            NoDebt = $noDebt[$n].Price; Hold = $held[$n].Price
        }
    }
    $sensitivities | Format-Table
    'Weighted sensitivities = {0:N4} / {1:N4} / {2:N4} / {3:N4}' -f (Get-WeightedValue $minus),(Get-WeightedValue $plus),(Get-WeightedValue $noDebt),(Get-WeightedValue $held)
    $screens = foreach ($name in $points.Keys) {
        $lowInputs = Get-Inputs
        $highInputs = Get-Inputs
        $lowInputs[$name] = $points[$name][1]
        $highInputs[$name] = $points[$name][2]
        $lowValue = Get-WeightedValue @(Get-Portfolio $lowInputs $rate)
        $highValue = Get-WeightedValue @(Get-Portfolio $highInputs $rate)
        [pscustomobject]@{
            Assumption=$name; Base=$inputs[$name]; Low=$lowInputs[$name]; High=$highInputs[$name]
            ValueLow=$lowValue; ValueHigh=$highValue; Spread=[math]::Abs($lowValue-$highValue)
        }
    }
    $screens | Sort-Object Spread -Descending | Format-Table
    if ($WriteSchedules) {
        $portfolio | Where-Object { $_.ID -ne 'E' } | ForEach-Object { $_.Records } | Export-Csv -LiteralPath (Join-Path $PSScriptRoot '02-model-schedules.csv') -NoTypeInformation
        $portfolio | Select-Object * -ExcludeProperty Records,PreFade | Export-Csv -LiteralPath (Join-Path $PSScriptRoot '02-model-values.csv') -NoTypeInformation
        $sensitivities | Export-Csv -LiteralPath (Join-Path $PSScriptRoot '02-model-sensitivities.csv') -NoTypeInformation
        $screens | Sort-Object Spread -Descending | Export-Csv -LiteralPath (Join-Path $PSScriptRoot '02-model-screen.csv') -NoTypeInformation
    }
}

