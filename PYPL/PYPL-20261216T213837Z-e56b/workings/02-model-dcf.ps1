[CmdletBinding()]
param(
    [hashtable]$Override = @{},
    [ValidateSet('Summary', 'Details', 'Object', 'Screen')][string]$Mode = 'Summary'
)

$ErrorActionPreference = 'Stop'

# USD billions and billions of shares. Rates are decimals. Prices per transaction are USD.
$valuationDate = [datetime]'2026-12-16'
$treasury = [decimal]0.0490
$erp = [decimal]0.0462
$requiredReturn = $treasury + $erp
$q4Days = [decimal]92
$elapsedDays = [decimal]77
$q4ShareOfYear = [decimal]0.26
$quarterDaysAfterOct21 = [decimal]56
$daysThroughSeptember = [decimal]273
$forecastDaysAfterValuationIn2026 = $q4Days - $elapsedDays

# PayPal 2026 Q3 10-Q cover and Notes 3, 6, 8, 11, 12 and 14.
$september = @{
    Assets = 81.622d; Liabilities = 62.139d; Equity = 19.483d
    Debt = 13.472d; FinanceLeaseDebt = 0.011d; CorporateLiquid = 13.337d
    StrategicAssets = 1.700d; SettlementAssets = 38.424d; SettlementPayable = 40.924d
    LoansHeld = 5.618d; LoansSale = 3.687d; RestrictedCreditFunding = 2.500d
    FixedAssets = 1.705d; Goodwill = 10.968d; IntangibleAssets = 0.154d
    OperatingLeaseAsset = 0.579d; OperatingLeaseLiability = 0.768d
    Oct21Shares = 0.830658298d; Dilution = 0.009d; NineMonthNetAwardAndPlanIssuance = 0.011d
    NineMonthRevenue = 25.619d; NineMonthEbit = 4.317d; NineMonthTM = 11.660d
    Oct1DebtPrincipal = 1.250d; Q3AverageRepurchasePrice = 54.55d
}

# Q4 model anchor. Transaction margin $4.040bn = $15.700bn full-year guide less $11.660bn YTD.
# Direct and overhead allocations are estimated. Corporate cash movements are separately bridged.
$q4 = @{
    CheckoutRevenue = 4.020d; ProcessingRevenue = 3.514d; ConsumerRevenue = 1.366d
    PayExpense = 4.440d; LossExpense = 0.420d
    Support = 0.455d; Sales = 0.570d; TechCash = 0.603d; Admin = 0.517d
    ChangeExpense = 0.175d; DA = 0.240d; Capex = 0.230d; SBC = 0.275d
    Settlement = 41.200d; LoansHeld = 5.550d; LoansSale = 3.900d
    CheckoutTpv = 146.0d; ProcessingTpv = 229.0d
    CorporateCashGeneration = 1.600d; BuybackBudget = 1.500d; DeclaredDividend = 0.116d
}

# High and low values are evidence ranges, not changes to scenario probabilities.
# Controls on price, routing and monetization act through the explicit driver where possible.
$inputs = [ordered]@{
    TerminalGrowth =             @{ Base = 0.030d; Low = 0.020d; High = 0.038d }
    TerminalReturnB =            @{ Base = 0.120d; Low = 0.0952d; High = 0.145d }
    CheckoutPrice =              @{ Base = 0.0000d; Low = -0.0025d; High = 0.0012d }
    CheckoutSelection =          @{ Base = 1.00d; Low = 0.83d; High = 1.13d }
    ProcessingSpread =           @{ Base = -0.00020d; Low = -0.00075d; High = 0.00060d }
    ProcessingGrowth =           @{ Base = 0.000d; Low = -0.023d; High = 0.018d }
    NetOverheadSavings =         @{ Base = 0.550d; Low = 0.180d; High = 0.950d }
    GrowthSupportCost =          @{ Base = 0.090d; Low = 0.055d; High = 0.135d }
    ConsumerAttachment =         @{ Base = 1.00d; Low = 0.77d; High = 1.27d }
    PaymentLossMultiple =        @{ Base = 1.00d; Low = 0.77d; High = 1.23d }
    CapexToRevenue =             @{ Base = 0.027d; Low = 0.021d; High = 0.034d }
    LoanInventoryScale =         @{ Base = 1.00d; Low = 0.80d; High = 1.30d }
    CoreWorkingCapitalPerSales = @{ Base = 0.025d; Low = -0.010d; High = 0.070d }
    NormalTax =                  @{ Base = 0.2075d; Low = 0.185d; High = 0.235d }
    DebtCost =                   @{ Base = 0.0440d; Low = 0.039d; High = 0.054d }
    RequiredCash =               @{ Base = 5.500d; Low = 4.000d; High = 7.300d }
    DilutedShares =              @{ Base = 0.000d; Low = 0.815d; High = 0.840d }
    CreditYield =                @{ Base = 0.148d; Low = 0.120d; High = 0.165d }
    FloatYield =                 @{ Base = 0.0395d; Low = 0.028d; High = 0.049d }
    Q4CashGeneration =           @{ Base = 1.600d; Low = 1.150d; High = 2.400d }
    CycleDrop =                  @{ Base = 0.105d; Low = 0.050d; High = 0.105d }
}

# Common annual drivers. The first entry is the FY27 opening model. Subsequent periods end Dec 16.
$retailOnlineGrowth = [decimal[]](0, .066, .064, .062, .059, .055, .050, .045, .041, .037)
$commonComplete = [decimal[]](.948, .949, .949, .951, .952, .952, .953, .953, .953, .953)
$attachmentRamp = [decimal[]](0, .16, .28, .42, .56, .70, .84, .93, 1, 1)
$savingsRamp = [decimal[]](0, .40, .70, .92, 1, 1, 1, 1, 1, 1)
$steadyRatioRamp = [decimal[]](0, 0, 0, 0, 0, 0, 0, .33, .67, 1)
$couponPath = [decimal[]](.0388, .0396, .0404, .0412, .0420, .0428, .0434, .0440, .0440, .0440)
$initialCheckoutReach = 1990d
$initialProcessingTpv = 973d
$initialConsumerCohort = .115d
$initialCheckoutTick = 74d
$initialProcessingTick = 92d
$inflation = .021d
$checkoutFundingStart = .01085d
$processingFundingStart = .01135d
$incrementalPaidServiceCost = .34d

# Checkout prices are variable fees before fixed fees, FX and incentives. PSP spreads are built separately.
# Country and merchant-level unit economics are private. These are net economic allocations consistent with consolidated history.
$scenarios = [ordered]@{
    A = @{
        Name = 'Wallet coexistence'; Probability = .45d; ResearchP5 = 44d; ResearchP10 = 57d
        Present = @(.840,.843,.845,.848,.850,.852,.854,.855,.856,.856)
        Select = @(.366,.364,.362,.361,.360,.359,.358,.358,.358,.358)
        CheckoutFee = @(.0244,.0242,.0241,.0240,.0239,.0237,.0235,.0233,.0231,.0230)
        Incentive = @(.0014,.0015,.0016,.0016,.0015,.0014,.0014,.0014,.0014,.0014)
        ProcessingGrowth = @(0,.095,.085,.077,.069,.061,.055,.051,.045,.039)
        CohortGrowth = @(0,.046,.044,.043,.041,.039,.037,.035,.033,.031)
        ActivityGrowth = @(0,.030,.028,.026,.024,.022,.018,.014,.010,.005)
        UsageCost = 1.00d; FundingCost = 1.00d; CostFlex = 1.00d; SalesScale = 1.00d
        LoanGrowth = .051d; TerminalLoanScale = 1.00d; ExtraAcquiredTools = .10d
    }
    B = @{
        Name = 'Wallet flywheel'; Probability = .20d; ResearchP5 = 52d; ResearchP10 = 76d
        Present = @(.840,.855,.872,.892,.909,.921,.933,.940,.945,.947)
        Select = @(.366,.385,.400,.426,.451,.468,.482,.490,.493,.493)
        CheckoutFee = @(.0244,.0243,.0244,.0245,.0247,.0248,.0248,.0248,.0247,.0246)
        Incentive = @(.0015,.0018,.0020,.0019,.0018,.0016,.0015,.0014,.0014,.0014)
        ProcessingGrowth = @(0,.111,.102,.093,.083,.074,.067,.059,.049,.043)
        CohortGrowth = @(0,.080,.080,.077,.073,.066,.058,.049,.041,.035)
        ActivityGrowth = @(0,.089,.085,.080,.070,.062,.047,.033,.019,.012)
        UsageCost = 1.11d; FundingCost = .98d; CostFlex = 1.04d; SalesScale = 1.12d
        LoanGrowth = .083d; TerminalLoanScale = 1.12d; ExtraAcquiredTools = .19d
    }
    C = @{
        Name = 'Checkout displacement'; Probability = .30d; ResearchP5 = 36d; ResearchP10 = 39d
        Present = @(.840,.823,.802,.780,.758,.742,.730,.725,.722,.720)
        Select = @(.366,.340,.318,.291,.268,.251,.239,.232,.227,.225)
        CheckoutFee = @(.0244,.0241,.0236,.0229,.0220,.0215,.0210,.0207,.0206,.0206)
        Incentive = @(.0015,.0017,.0018,.0019,.0019,.0018,.0016,.0015,.0015,.0015)
        ProcessingGrowth = @(0,.094,.085,.077,.068,.060,.054,.049,.044,.040)
        CohortGrowth = @(0,.026,.021,.015,.013,.017,.021,.026,.028,.030)
        ActivityGrowth = @(0,.013,.010,.008,.008,.009,.010,.010,.008,.006)
        UsageCost = .95d; FundingCost = 1.01d; CostFlex = .95d; SalesScale = .93d
        LoanGrowth = .021d; TerminalLoanScale = .86d; ExtraAcquiredTools = .05d
    }
    D = @{
        Name = 'Mandatory unbundling'; Probability = .04d; ResearchP5 = 36d; ResearchP10 = 45d
        Present = @(.840,.831,.806,.787,.768,.771,.775,.779,.782,.783)
        Select = @(.366,.357,.343,.327,.315,.321,.326,.329,.331,.332)
        CheckoutFee = @(.0244,.0232,.0210,.0191,.0179,.0178,.0178,.0179,.0180,.0180)
        Incentive = @(.0015,.0018,.0022,.0024,.0022,.0018,.0016,.0014,.0013,.0013)
        ProcessingGrowth = @(0,.090,.083,.073,.066,.059,.054,.049,.044,.040)
        CohortGrowth = @(0,.032,.029,.027,.028,.031,.033,.034,.034,.032)
        ActivityGrowth = @(0,.017,.017,.015,.014,.014,.012,.012,.009,.006)
        UsageCost = 1.04d; FundingCost = 1.025d; CostFlex = .99d; SalesScale = 1.03d
        LoanGrowth = .035d; TerminalLoanScale = .94d; ExtraAcquiredTools = .07d
    }
}
$defaultProbability = .01d
$failure = @{
    CorporateRecovery = 1d; StrategicRecovery = .45d; SettlementRecovery = .92d
    LoanRecovery = .70d; GoodwillAndIntangibleRecovery = .05d; OtherAssetRecovery = .40d
    PriorityAndWindDownCost = 1.75d; YearsToDistribution = 3
}

if (121d / (1.1d * 1.1d) -ne 100d -or .1d + .2d -ne .3d) { throw 'Decimal check failed.' }

function Get-Inputs([hashtable]$Changes) {
    $result = @{}
    foreach ($key in $inputs.Keys) { $result[$key] = $inputs[$key].Base }
    foreach ($key in $Changes.Keys) {
        if (-not $result.ContainsKey($key)) { throw "Unknown model input $key" }
        $result[$key] = [decimal]$Changes[$key]
    }
    return $result
}

function Get-OpeningPosition([hashtable]$Assumptions) {
    $elapsed = $elapsedDays / $q4Days
    $reportedDebt = $september.Debt + $september.FinanceLeaseDebt
    $latestExcess = $september.CorporateLiquid + $september.StrategicAssets - $Assumptions.RequiredCash
    $invested = $september.Equity + $reportedDebt - $latestExcess
    $q4BuybacksSoFar = $q4.BuybackBudget * $elapsed
    $cashBeforeValuation = $Assumptions.Q4CashGeneration * $elapsed
    $excess = $latestExcess + $cashBeforeValuation - $q4BuybacksSoFar - $september.Oct1DebtPrincipal - $q4.DeclaredDividend
    $projectedShares = $september.Oct21Shares + $september.Dilution -
        ($q4.BuybackBudget * $quarterDaysAfterOct21 / $q4Days / $september.Q3AverageRepurchasePrice) +
        ($september.NineMonthNetAwardAndPlanIssuance * $quarterDaysAfterOct21 / $daysThroughSeptember)
    if ($Assumptions.DilutedShares -gt 0) { $projectedShares = $Assumptions.DilutedShares }

    $initialOperatingAssets = $september.Assets - $latestExcess
    $initialOperatingLiabilities = $september.Liabilities - $reportedDebt
    $loanHeld = $september.LoansHeld + $elapsed * ($q4.LoansHeld - $september.LoansHeld)
    $loanSale = $september.LoansSale + $elapsed * ($q4.LoansSale - $september.LoansSale)
    $fixed = $september.FixedAssets + $elapsed * ($q4.Capex - $q4.DA + .045d)
    $intangibles = $september.IntangibleAssets - $elapsed * .045d
    $initialCoreAssets = $initialOperatingAssets - $Assumptions.RequiredCash - $september.SettlementAssets -
        $september.LoansHeld - $september.LoansSale - $september.FixedAssets - $september.Goodwill -
        $september.IntangibleAssets - $september.OperatingLeaseAsset
    $initialCoreLiabs = $initialOperatingLiabilities - $september.SettlementPayable - $september.OperatingLeaseLiability
    $clientPayable = $september.SettlementPayable + $elapsed * ($q4.Settlement - $september.SettlementPayable)
    $operatingAssets = $Assumptions.RequiredCash + $clientPayable - $september.RestrictedCreditFunding +
        $loanHeld + $loanSale + $fixed + $intangibles + $september.Goodwill + $september.OperatingLeaseAsset + $initialCoreAssets
    $operatingLiabilities = $clientPayable + $september.OperatingLeaseLiability + $initialCoreLiabs
    $debt = $reportedDebt - $september.Oct1DebtPrincipal
    return @{
        LatestExcess = $latestExcess; Excess = $excess; Shares = $projectedShares; Invested = $invested
        Leverage = $reportedDebt / $invested; Debt = $debt; DebtAtFiling = $reportedDebt
        CashGenerationToDate = $cashBeforeValuation; BuybacksToDate = $q4BuybacksSoFar
        OperatingCash = $Assumptions.RequiredCash; Held = $loanHeld; Sale = $loanSale
        Funded = $september.RestrictedCreditFunding; Fixed = $fixed; Intangibles = $intangibles
        Goodwill = $september.Goodwill; CoreAssets = $initialCoreAssets; CoreLiabs = $initialCoreLiabs
        LeaseAsset = $september.OperatingLeaseAsset; LeaseLiab = $september.OperatingLeaseLiability
        Settlement = $clientPayable; OperatingAssets = $operatingAssets; OperatingLiabilities = $operatingLiabilities
        Equity = $operatingAssets - $operatingLiabilities - $debt
    }
}

function Get-Blend([decimal]$Annual, [decimal]$Q4) {
    $stub = $forecastDaysAfterValuationIn2026 / $q4Days
    return $Annual * (1d - $q4ShareOfYear * $stub) + $Q4 * $stub
}

function Get-Scenario([string]$Id, [hashtable]$Assumptions, [decimal]$DiscountRate,
    [bool]$NoBorrowing, [bool]$HoldRatios, [hashtable]$Opening) {
    $case = $scenarios[$Id]
    $discount = 1d
    $pv = 0d
    $debt = $Opening.Debt
    $equity = $Opening.Equity
    $openingDebt = $debt
    $netLoan = $Opening.Held + $Opening.Sale - $Opening.Funded
    $coreNet = $Opening.OperatingCash + $Opening.CoreAssets - $Opening.CoreLiabs + $Opening.LeaseAsset - $Opening.LeaseLiab
    $priorCoreNet = $coreNet
    $priorRevenue = $september.NineMonthRevenue + $q4.CheckoutRevenue + $q4.ProcessingRevenue + $q4.ConsumerRevenue
    $lastRevenue = $priorRevenue
    $checkoutReach = $initialCheckoutReach
    $pspTrend = $initialProcessingTpv
    $consumerCohort = $initialConsumerCohort
    $activity = 1d
    $priceLevel = 1d
    $loanTrend = .97d * ($Opening.Held + $Opening.Sale)
    $openingGrossLoans = $Opening.Held + $Opening.Sale
    $fixed = $Opening.Fixed
    $intangibles = $Opening.Intangibles
    $goodwill = $Opening.Goodwill
    $cycleMultiplier = 1d
    $previousRevenue = $priorRevenue
    $preFade = $null
    $end = $null
    $rows = for ($i = 0; $i -lt 10; $i++) {
        $period = $i + 1
        $ramp = $attachmentRamp[$i]
        $maturityFade = $steadyRatioRamp[$i]
        if ($i -gt 0) {
            $checkoutReach *= 1d + $retailOnlineGrowth[$i]
            # Growth sensitivity tapers as the long-run market approaches its mature rate.
            $pspTrend *= 1d + [decimal]$case.ProcessingGrowth[$i] + $Assumptions.ProcessingGrowth * (1d - .65d * $maturityFade)
            $consumerCohort *= 1d + [decimal]$case.CohortGrowth[$i]
            $activity *= 1d + [decimal]$case.ActivityGrowth[$i]
            $priceLevel *= 1d + $inflation
            $loanGrowth = $case.LoanGrowth + (.030d - $case.LoanGrowth) * $maturityFade
            $loanTrend *= 1d + $loanGrowth
        }

        $checkoutTicket = $initialCheckoutTick * $priceLevel
        $processingTicket = $initialProcessingTick * $priceLevel
        $selection = [decimal]$case.Select[$i] * (1d + ($Assumptions.CheckoutSelection - 1d) * $ramp)
        $checkoutTrend = $checkoutReach * [decimal]$case.Present[$i] * $selection * $commonComplete[$i]
        $fixedCheckoutFee = .20d / $checkoutTicket
        $checkoutFee = [decimal]$case.CheckoutFee[$i] + $fixedCheckoutFee + .00148d -
            [decimal]$case.Incentive[$i] + $Assumptions.CheckoutPrice * $ramp
        $pspNetVariable = .01366d - .00062d * $ramp + $Assumptions.ProcessingSpread * $ramp
        $pspFee = $pspNetVariable + .080d / $processingTicket + .00032d
        $paidPerCohort = (4d * 96d * .0150d + 14d * 38d * .0085d + 8d) * $activity * $priceLevel
        $basePaidActivity = $consumerCohort * $paidPerCohort
        $paidActivity = $basePaidActivity * (1d + ($Assumptions.ConsumerAttachment - 1d) * $ramp)
        $creditYield = $Assumptions.CreditYield - .006d * $ramp
        $loanGross = $loanTrend * (1d + ($case.TerminalLoanScale - 1d) * $ramp)
        $averageGrossLoans = ($openingGrossLoans + $loanGross) / 2d
        $creditRevenue = $averageGrossLoans * $creditYield
        $floatBase = 27.85d * (1d + .53d * ($consumerCohort / $initialConsumerCohort - 1d))
        $floatRate = $Assumptions.FloatYield - .0045d * $ramp
        $floatRevenue = $floatBase * $floatRate
        $otherConsumer = .73d * $priceLevel * (1d + .60d * ($consumerCohort / $initialConsumerCohort - 1d))
        $consumerTrend = $paidActivity + $creditRevenue + $floatRevenue + $otherConsumer
        $revenueTrend = $checkoutTrend * $checkoutFee + $pspTrend * $pspFee + $consumerTrend
        if ($period -eq 3) { $cycleMultiplier = $previousRevenue * (1d - $Assumptions.CycleDrop) / $revenueTrend }
        elseif ($period -eq 4) { $cycleMultiplier = .955d }
        else { $cycleMultiplier = 1d }
        if ($cycleMultiplier -le 0 -or $cycleMultiplier -gt 1.01d) { throw "Invalid cycle multiplier for $Id" }

        $checkoutTpv = $checkoutTrend * $cycleMultiplier
        $pspTpv = $pspTrend * $cycleMultiplier
        $checkoutRev = $checkoutTpv * $checkoutFee
        $processingRev = $pspTpv * $pspFee
        $consumerRev = $consumerTrend * $cycleMultiplier
        $checkoutFunding = $checkoutTpv * ($checkoutFundingStart - .00073d * $ramp) * (1d + ($case.FundingCost - 1d) * $ramp)
        $pspFunding = $pspTpv * ($processingFundingStart - .00040d * $ramp) * (1d + ($case.FundingCost - 1d) * $ramp)
        $consumerFunding = (.73d + .24d * ($activity - 1d)) * $cycleMultiplier * $priceLevel *
            (1d + ($case.UsageCost - 1d) * $ramp) +
            ($paidActivity - $basePaidActivity) * $incrementalPaidServiceCost * $cycleMultiplier
        $payExpense = $checkoutFunding + $pspFunding + $consumerFunding
        $cycleLoss = 1d + 1.35d * (1d - $cycleMultiplier)
        $paymentLoss = ($checkoutTpv * (.00098d - .00010d * $ramp) + $pspTpv * .00040d + .18d * $priceLevel * $cycleMultiplier) *
            (1d + ($Assumptions.PaymentLossMultiple - 1d) * $ramp) * $cycleLoss
        $creditLoss = $averageGrossLoans * (.042d - .004d * $ramp) * $cycleLoss
        $lossExpense = $paymentLoss + $creditLoss
        $checkoutIndex = $checkoutTpv / 580d
        $volumeIndex = ($checkoutTpv / $checkoutTicket + $pspTpv / $processingTicket) / 18.4d
        $consumerIndex = $consumerCohort / $initialConsumerCohort
        $flex = 1d + ($case.CostFlex - 1d) * $ramp
        $salesScale = 1d + ($case.SalesScale - 1d) * $ramp
        $revenue = $checkoutRev + $processingRev + $consumerRev
        $incrementalSupport = [math]::Max(0d, $revenue - 35.5d * $priceLevel) * $Assumptions.GrowthSupportCost
        $support = (1.22d * $priceLevel + .66d * $volumeIndex) * $flex + .15d * $incrementalSupport
        $sales = (1.24d * $priceLevel + .74d * $checkoutIndex + .43d * $consumerIndex) * $salesScale + .35d * $incrementalSupport
        $techCash = (1.75d * $priceLevel + .44d * $volumeIndex + .29d * $consumerIndex) * $flex + .40d * $incrementalSupport
        $admin = 1.60d * $priceLevel + .47d * $volumeIndex + .10d * $incrementalSupport
        $savings = $Assumptions.NetOverheadSavings * $savingsRamp[$i] * $priceLevel
        $support -= .18d * $savings
        $techCash -= .46d * $savings
        $admin -= .36d * $savings
        $change = .175d * $priceLevel + .21d * (1d - $savingsRamp[$i])
        if ($Id -eq 'D') { $change += .37d * $ramp * (1d - $maturityFade) }
        $da = $revenue * (.027d - .003d * $ramp)
        $capex = $revenue * ($Assumptions.CapexToRevenue + .001d * (1d - $ramp))
        $sbcMemo = (.99d * $priceLevel + .10d * $volumeIndex) * $flex

        if ($period -eq 1) {
            $checkoutTpv = Get-Blend $checkoutTpv $q4.CheckoutTpv
            $pspTpv = Get-Blend $pspTpv $q4.ProcessingTpv
            $checkoutRev = Get-Blend $checkoutRev $q4.CheckoutRevenue
            $processingRev = Get-Blend $processingRev $q4.ProcessingRevenue
            $consumerRev = Get-Blend $consumerRev $q4.ConsumerRevenue
            $payExpense = Get-Blend $payExpense $q4.PayExpense
            $lossExpense = Get-Blend $lossExpense $q4.LossExpense
            $support = Get-Blend $support $q4.Support
            $sales = Get-Blend $sales $q4.Sales
            $techCash = Get-Blend $techCash $q4.TechCash
            $admin = Get-Blend $admin $q4.Admin
            $change = Get-Blend $change $q4.ChangeExpense
            $da = Get-Blend $da $q4.DA
            $capex = Get-Blend $capex $q4.Capex
            $sbcMemo = Get-Blend $sbcMemo $q4.SBC
            $revenue = $checkoutRev + $processingRev + $consumerRev
        }
        $ebit = $revenue - $payExpense - $lossExpense - $support - $sales - $techCash - $admin - $change - $da
        $normalWcRatio = $Assumptions.CoreWorkingCapitalPerSales
        if ($HoldRatios -and $period -gt 7) {
            $da = $preFade.DaRatio * $revenue
            $capex = $preFade.CapexRatio * $revenue
            $ebit = $preFade.Margin * $revenue
            $normalWcRatio = $preFade.WcRatio
        }

        $operatingCash = $Opening.OperatingCash * (.70d + .30d * $revenue / $priorRevenue)
        $baseCore = $Opening.CoreAssets - $Opening.CoreLiabs
        $coreForecast = $baseCore + $normalWcRatio * ($revenue - $priorRevenue) - ($operatingCash - $Opening.OperatingCash)
        $coreAssets = $Opening.CoreAssets * (1d + .22d * ($revenue / $priorRevenue - 1d))
        $coreLiabs = $coreAssets - $coreForecast
        $leaseAsset = $Opening.LeaseAsset * (1d + .30d * ($revenue / $priorRevenue - 1d))
        $leaseLiab = $Opening.LeaseLiab * (1d + .30d * ($revenue / $priorRevenue - 1d))
        $coreNet = $operatingCash + $coreAssets - $coreLiabs + $leaseAsset - $leaseLiab
        if ($period -eq 7) { $preFade = @{ Margin = $ebit / $revenue; CapexRatio = $capex / $revenue; DaRatio = $da / $revenue; WcRatio = $normalWcRatio } }
        $wc = $coreNet - $priorCoreNet
        $retained = $loanGross * (.62d + .025d * $ramp) * (1d - .24d * (1d - $cycleMultiplier))
        $inventoryScale = (1d + ($Assumptions.LoanInventoryScale - 1d) * $ramp)
        $sale = $loanGross * (.38d - .025d * $ramp) * $inventoryScale * (1d + .55d * (1d - $cycleMultiplier))
        $matchedOperatingFunding = $Opening.Funded * (1d + .38d * ($loanGross / ($Opening.Held + $Opening.Sale) - 1d))
        $currentNetLoan = $retained + $sale - $matchedOperatingFunding
        $netLoanInvestment = $currentNetLoan - $netLoan
        $acquiredTools = (.09d + $case.ExtraAcquiredTools * $ramp) * $priceLevel
        $otherInvestment = $netLoanInvestment + $acquiredTools
        $netInvestment = $capex - $da + $wc + $otherInvestment
        $netBorrow = $Opening.Leverage * $netInvestment
        if ($NoBorrowing) { $netBorrow = 0d }
        $openingDebt = $debt
        $debtCost = $couponPath[$i] + ($Assumptions.DebtCost - .044d)
        if ($Id -eq 'C' -or $Id -eq 'D') { $debtCost += .0035d * $ramp }
        $interest = $openingDebt * $debtCost
        $taxRate = $Assumptions.NormalTax - .010d * (1d - $ramp)
        $tax = [math]::Max(0d, ($ebit - $interest) * $taxRate)
        $ni = $ebit - $interest - $tax
        $owner = $ni - $netInvestment + $netBorrow

        $amortization = [math]::Min($intangibles, .070d)
        $intangibles += $acquiredTools - $amortization
        $fixed += $capex - ($da - $amortization)
        if ($fixed -lt 0d) { throw "Negative productive assets for $Id at P$period" }
        $settlementPayables = $Opening.Settlement * (.38d + .62d * (($checkoutTpv + $pspTpv) / 1553d))
        $settlementAssets = $settlementPayables - $matchedOperatingFunding
        $operatingAssets = $operatingCash + $coreAssets + $leaseAsset + $fixed + $intangibles + $goodwill + $retained + $sale + $settlementAssets
        $operatingLiabilities = $coreLiabs + $leaseLiab + $settlementPayables
        $debt += $netBorrow
        $equity += $ni - $owner
        $balanceError = $operatingAssets - $operatingLiabilities - $debt - $equity
        if ([math]::Abs($balanceError) -gt .000001d) { throw "Unbalanced in $Id at P$period ($balanceError)" }
        $discount *= 1d + $DiscountRate
        $pv += $owner / $discount
        $end = [pscustomobject][ordered]@{
            ID = $Id; Period = $period; End = $valuationDate.AddYears($period).ToString('yyyy-MM-dd')
            CheckoutTpv = $checkoutTpv; ProcessingTpv = $pspTpv; CheckoutRevenue = $checkoutRev
            ProcessingRevenue = $processingRev; ConsumerRevenue = $consumerRev; Revenue = $revenue
            Growth = $revenue / $lastRevenue - 1d; TransactionExpense = $payExpense; CreditAndFraud = $lossExpense
            Support = $support; Sales = $sales; TechnologyExDA = $techCash; Admin = $admin; ChangeExpense = $change
            SBCMemo = $sbcMemo; EBIT = $ebit; Margin = $ebit / $revenue; Interest = $interest; Tax = $tax
            NetIncome = $ni; DA = $da; Capex = $capex; WcInvestment = $wc; OtherInvestment = $otherInvestment
            AcquiredTools = $acquiredTools; NetLoanInvestment = $netLoanInvestment; NetInvestment = $netInvestment
            DebtOpen = $openingDebt; DebtCost = $debtCost; NetBorrowing = $netBorrow; OwnerFlow = $owner
            DiscountFactor = 1d / $discount; PvOwnerFlow = $owner / $discount
            Cash = $operatingCash; CoreAssets = $coreAssets; LeaseAsset = $leaseAsset; PPE = $fixed
            IntangibleAssets = $intangibles; Goodwill = $goodwill; RetainedLoans = $retained; LoanInventory = $sale
            CustomerAssets = $settlementAssets; OperatingAssets = $operatingAssets
            CustomerPayable = $settlementPayables; MatchingCreditFunding = $matchedOperatingFunding
            CoreLiabs = $coreLiabs; LeaseLiab = $leaseLiab; OperatingLiabs = $operatingLiabilities
            DebtClose = $debt; BookEquity = $equity; BalanceCheck = $balanceError; CoreNet = $coreNet
        }
        $netLoan = $currentNetLoan
        $openingGrossLoans = $retained + $sale
        $priorCoreNet = $coreNet
        $lastRevenue = $revenue
        $previousRevenue = $revenue
        $end
    }

    $g = $Assumptions.TerminalGrowth
    $newReturn = $DiscountRate
    if ($Id -eq 'B') { $newReturn = [math]::Max($DiscountRate, $Assumptions.TerminalReturnB) }
    if ($DiscountRate -le $g) { throw 'Discount rate must exceed terminal growth.' }
    $terminalRevenue = $end.Revenue * (1d + $g)
    $terminalEbit = $end.Margin * $terminalRevenue
    $terminalInterest = $debt * $end.DebtCost
    $terminalTax = ($terminalEbit - $terminalInterest) * $Assumptions.NormalTax
    $terminalNi = $terminalEbit - $terminalInterest - $terminalTax
    $terminalNopat = $terminalEbit * (1d - $Assumptions.NormalTax)
    $terminalInvestment = $g / $newReturn * $terminalNopat
    $terminalBorrow = $Opening.Leverage * $terminalInvestment
    if ($NoBorrowing) { $terminalBorrow = 0d }
    $terminalFlow = $terminalNi - $terminalInvestment + $terminalBorrow
    $terminalValue = $terminalFlow / ($DiscountRate - $g)
    $pvTerminal = $terminalValue / $discount
    $rawEquity = $pv + $pvTerminal + $Opening.Excess
    return [pscustomobject][ordered]@{
        Id = $Id; Name = $case.Name; Probability = $case.Probability; ResearchP5 = $case.ResearchP5
        ResearchP10 = $case.ResearchP10; P5Revenue = $rows[4].Revenue; P10Revenue = $end.Revenue
        TerminalRevenue = $terminalRevenue; TerminalEbit = $terminalEbit; TerminalInterest = $terminalInterest
        TerminalTax = $terminalTax; TerminalNI = $terminalNi; TerminalNOPAT = $terminalNopat
        NewCapitalReturn = $newReturn; ReinvestmentShare = $g / $newReturn
        TerminalInvestment = $terminalInvestment; TerminalBorrowing = $terminalBorrow; TerminalFlow = $terminalFlow
        TerminalValue = $terminalValue; TerminalPV = $pvTerminal; ExplicitPV = $pv; ExcessAssets = $Opening.Excess
        RawEquity = $rawEquity; Equity = [math]::Max(0d, $rawEquity)
        RawPerShare = $rawEquity / $Opening.Shares; Value = [math]::Max(0d, $rawEquity) / $Opening.Shares
        PreFade = $preFade; Rows = $rows
    }
}

function Get-DefaultValue([decimal]$DiscountRate, [decimal]$Shares) {
    $grossLoans = $september.LoansHeld + $september.LoansSale
    $goodwillAndIntangible = $september.Goodwill + $september.IntangibleAssets
    $grossOther = $september.Assets - $september.CorporateLiquid - $september.StrategicAssets -
        $september.SettlementAssets - $grossLoans - $goodwillAndIntangible
    $recovery = $september.CorporateLiquid * $failure.CorporateRecovery + $september.StrategicAssets * $failure.StrategicRecovery +
        $september.SettlementAssets * $failure.SettlementRecovery + $grossLoans * $failure.LoanRecovery +
        $goodwillAndIntangible * $failure.GoodwillAndIntangibleRecovery + $grossOther * $failure.OtherAssetRecovery
    $net = $recovery - $september.Liabilities - $failure.PriorityAndWindDownCost
    $discount = 1d
    for ($i = 0; $i -lt $failure.YearsToDistribution; $i++) { $discount *= 1d + $DiscountRate }
    return [pscustomobject]@{
        Id = 'E'; Name = 'Settlement failure'; Probability = $defaultProbability
        RecoveryAssets = $recovery; Claims = $september.Liabilities + $failure.PriorityAndWindDownCost
        BookOtherAssets = $grossOther; DistributionUnfloored = $net; RawEquity = $net / $discount
        Equity = [math]::Max(0d, $net) / $discount; RawPerShare = $net / $discount / $Shares
        Value = [math]::Max(0d, $net) / $discount / $Shares
    }
}

function Get-Portfolio([hashtable]$Assumptions, [decimal]$DiscountRate, [bool]$NoBorrowing = $false, [bool]$HoldRatios = $false) {
    $opening = Get-OpeningPosition $Assumptions
    $cases = [ordered]@{}
    $value = 0d
    $weight = 0d
    foreach ($id in $scenarios.Keys) {
        $one = Get-Scenario $id $Assumptions $DiscountRate $NoBorrowing $HoldRatios $opening
        $cases[$id] = $one
        $value += $one.Value * $one.Probability
        $weight += $one.Probability
    }
    $cases.E = Get-DefaultValue $DiscountRate $opening.Shares
    $value += $cases.E.Value * $cases.E.Probability
    $weight += $cases.E.Probability
    if ($weight -ne 1d) { throw 'Probabilities do not sum to one.' }
    return [pscustomobject]@{ DiscountRate = $DiscountRate; WeightedValue = $value; Cases = $cases; Opening = $opening }
}

$active = Get-Inputs $Override
$base = Get-Portfolio $active $requiredReturn
if ($Mode -eq 'Object') { return $base }
if ($Mode -eq 'Details') {
    [pscustomobject]$base | ConvertTo-Json -Depth 12
    return
}
if ($Mode -eq 'Screen') {
    $screen = foreach ($key in $inputs.Keys) {
        $oneLow = Get-Inputs $Override
        $oneLow[$key] = $inputs[$key].Low
        $oneHigh = Get-Inputs $Override
        $oneHigh[$key] = $inputs[$key].High
        $low = Get-Portfolio $oneLow $requiredReturn
        $high = Get-Portfolio $oneHigh $requiredReturn
        [pscustomobject]@{
            Assumption = $key; Base = $active[$key]; Low = $inputs[$key].Low; High = $inputs[$key].High
            LowValue = $low.WeightedValue; HighValue = $high.WeightedValue
            Span = [math]::Abs($high.WeightedValue - $low.WeightedValue)
        }
    }
    [pscustomobject]@{ Base = $base.WeightedValue; Screen = @($screen | Sort-Object Span -Descending) } | ConvertTo-Json -Depth 6
    return
}

$down = Get-Portfolio $active ($requiredReturn - .01d)
$up = Get-Portfolio $active ($requiredReturn + .01d)
$noBorrow = Get-Portfolio $active $requiredReturn $true
$hold = Get-Portfolio $active $requiredReturn $false $true
'Decimal checks passed.'
'Valuation date {0:yyyy-MM-dd} | Treasury {1:P2} | ERP {2:P2} | r {3:P2}' -f $valuationDate, $treasury, $erp, $requiredReturn
'Shares (bn) {0:N9} | Excess assets (USD bn) {1:N6} | L {2:P6} | Weighted value {3:N4}' -f $base.Opening.Shares, $base.Opening.Excess, $base.Opening.Leverage, $base.WeightedValue
foreach ($id in $base.Cases.Keys) {
    $c = $base.Cases[$id]
    'Case {0}: value {1:N4}; raw {2:N4}; P5 revenue {3:N3}; P10 revenue {4:N3}; r-100 {5:N4}; r+100 {6:N4}; no borrowing {7:N4}; prefade hold {8:N4}' -f `
        $id, $c.Value, $c.RawPerShare, $c.P5Revenue, $c.P10Revenue, $down.Cases[$id].Value,
        $up.Cases[$id].Value, $noBorrow.Cases[$id].Value, $hold.Cases[$id].Value
}
'Weighted sensitivity: r-100 {0:N4}; r+100 {1:N4}; no borrowing {2:N4}; prefade hold {3:N4}' -f `
    $down.WeightedValue, $up.WeightedValue, $noBorrow.WeightedValue, $hold.WeightedValue
