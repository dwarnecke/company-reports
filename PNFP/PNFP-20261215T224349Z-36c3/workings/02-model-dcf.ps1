param(
    [switch]$Schedules,
    [switch]$Sensitivity,
    [switch]$UseInitialAssumptions,
    [switch]$ExportSchedules,
    [string]$InputName,
    [decimal]$InputValue
)
$ErrorActionPreference = 'Stop'

# Dollar amounts are USD billions, shares are billions. Rates use decimal arithmetic.
$treasury = 0.0484d
$erp = 0.0462d
$discountRate = $treasury + $erp
$shares = 0.151726528d
$excessAssets = 0d
$parentDebt = 1.757d
$debtShare = $parentDebt / (14.610d + $parentDebt)
$quarterElapsed = 76d / 92d
$firstStub = 16d / 365d
$preferred = 0.781d
$minority = 0.003d
$goodwill = 3.484d
$aoci = -0.771d
$startingRwa = 10.321d / 0.1002d
$openingCreditMark = 0.640d
$q4CommonIncome = 0.365d
$q4CommonDistribution = 0.07556d
$q4SbcCashResidual = 0.005d
$starting = @{
    Loans = 89.808d + (94d - 0.600d - 89.808d) * $quarterElapsed
    Deposits = 103.036d + (107d - 103.036d) * $quarterElapsed
    Securities = 20.570d
    Cash = 7.221d
    HeldForSale = 0.686d
    Premises = 0.895d + 0.003d * $quarterElapsed
    Boli = 2.218d
    Allowance = 0.986d
    BhgInvestment = 0.265d
    OperatingAssets = 5.790d - 0.265d
    OperatingLiabilities = 2.468d
    Intangible = 0.999d - 0.045d * $quarterElapsed
    Common = 14.610d - $preferred - $minority +
        ($q4CommonIncome + $q4SbcCashResidual) * $quarterElapsed - $q4CommonDistribution
}
$priorRwa = $startingRwa + 0.935d * ($starting.Loans - 89.808d)
$cetBridge = 10.321d - (14.610d - $preferred - $minority - $goodwill - 0.999d) + $aoci
$p4BalanceLoanBases = @(52.1d,24d,13.708d)
$capitalAoci = @(0d,0d,0.2d,0.4d,0.6d,0.8d,1d,1d,1d,1d)
$intangibleAmort = @(0.165d,0.147d,0.130d,0.113d,0.100d,0.087d,0.070d,0.053d,0.038d,0.025d)
$markAccretion = @(0.118d,0.095d,0.075d,0.060d,0.047d,0.038d,0.030d,0.024d,0.018d,0.014d)
$fedAndFtp = @(0.042d,0.043d,0.038d,0.038d,0.039d,0.039d,0.039d,0.039d,0.039d,0.039d)
$securitiesYield = @(0.044d,0.044d,0.042d,0.042d,0.042d,0.042d,0.042d,0.042d,0.042d,0.042d)
$cashYield = @(0.040d,0.041d,0.033d,0.034d,0.035d,0.035d,0.035d,0.035d,0.035d,0.035d)
$loanYields = @(0.0600d,0.0600d,0.0568d,0.0572d,0.0576d,0.0578d,0.0578d,0.0576d,0.0574d,0.0573d)
$loanYieldOffsets = @(0.0030d,-0.0020d,-0.0079d)
$weightedDepositRates = @(0.0227d,0.0235d,0.0220d,0.0220d,0.0224d,0.0227d,0.0230d,0.0232d,0.0233d,0.0233d)
$wholesaleSpreads = @(0.004d,0.004d,0.008d,0.006d,0.005d,0.005d,0.005d,0.005d,0.005d,0.005d)
$noninterestDepositMix = @(0.199d,0.197d,0.188d,0.194d,0.199d,0.200d,0.200d,0.200d,0.200d,0.200d)
$reserveTargets = @(0.0110d,0.0115d,0.0145d,0.0122d,0.0115d,0.0115d,0.0115d,0.0115d,0.0115d,0.0115d)
$cashTaxTiming = @(0.005d,0.005d,0.005d,0.005d,0.005d,0d,0d,0d,0d,0d)
$mortgageVolumes = @(1.01d,1.02d,0.95d,1.12d,1.15d,1.15d,1.16d,1.16d,1.16d,1.16d)
$marketActivity = @(1.00d,1.00d,0.83d,1.03d,1.00d,1.00d,1.00d,1.00d,1.00d,1.00d)
$capitalTargets = @(0.1025d,0.1035d,0.1065d,0.1065d,0.1065d,0.1065d,0.1065d,0.1065d,0.1065d,0.1065d)
$baseAssumptions = @{
    TerminalGrowth = 0.038d
    DepositRateShift = 0d
    LoanYieldShift = 0d
    ExpenseFactor = 1d
    LoanGrowthShift = 0d
    CapitalTargetShift = 0d
    LossRateShift = 0d
    FeeFactor = 1d
    RwaFactor = 1d
    TaxShift = 0d
    CapexRate = 0.017d
    BhgFactor = 1d
    ParentCoupon = 0.059d
    ConversionExpense = 0.085d
    CashFloor = 0.069d
    ResolutionHaircut = 0.085d
}
# Bounds represent specific economic alternatives, applied one at a time.
$ranges = [ordered]@{
    TerminalGrowth = @(0.027d,0.051d)
    DepositRateShift = @(-0.0018d,0.0025d)
    LoanYieldShift = @(-0.0025d,0.0020d)
    ExpenseFactor = @(0.965d,1.050d)
    LoanGrowthShift = @(-0.012d,0.010d)
    CapitalTargetShift = @(-0.004d,0.005d)
    LossRateShift = @(-0.0012d,0.0016d)
    FeeFactor = @(0.92d,1.09d)
    RwaFactor = @(0.87d,1.07d)
    TaxShift = @(-0.010d,0.018d)
    CapexRate = @(0.013d,0.021d)
    BhgFactor = @(0.65d,1.35d)
    ParentCoupon = @(0.051d,0.069d)
    ConversionExpense = @(0.050d,0.160d)
    CashFloor = @(0.060d,0.081d)
    ResolutionHaircut = @(0.065d,0.110d)
}
$finalChanges = @{ DepositRateShift = -0.0005d }

$aLoanGrowth = @(0.085d,0.074d,-0.015d,0.082d,0.076d,0.069d,0.063d,0.057d,0.049d,0.043d)
$aDepositGrowth = @(0.091d,0.075d,0.007d,0.072d,0.070d,0.065d,0.060d,0.055d,0.048d,0.043d)
$bLoanGrowth = @(0.034d,0.021d,-0.027d,0.039d,0.047d,0.049d,0.047d,0.045d,0.042d,0.040d)
$bDepositGrowth = @(0.010d,-0.002d,-0.024d,0.025d,0.044d,0.049d,0.044d,0.043d,0.042d,0.041d)
$aLoss = @(0.0024d,0.0034d,0.0084d,0.0052d,0.0046d,0.0044d,0.0044d,0.0044d,0.0045d,0.0045d)
$bLoss = @(0.0030d,0.0047d,0.0100d,0.0064d,0.0052d,0.0050d,0.0049d,0.0049d,0.0048d,0.0048d)
$staffA = @(0.045d,0.043d,0.013d,0.036d,0.029d,0.026d,0.023d,0.021d,0.019d,0.017d)
$staffB = @(0.020d,-0.010d,-0.017d,0.004d,0.011d,0.016d,0.019d,0.020d,0.020d,0.018d)
$wealthFlowA = @(0.063d,0.056d,0.006d,0.048d,0.046d,0.043d,0.040d,0.037d,0.034d,0.029d)
$wealthFlowB = @(0.013d,-0.014d,-0.006d,0.019d,0.029d,0.033d,0.034d,0.034d,0.034d,0.029d)
$wealthMarket = @(0.033d,0.050d,-0.110d,0.085d,0.055d,0.045d,0.043d,0.040d,0.035d,0.033d)
$bhgEarnings = @(0.151d,0.163d,0.120d,0.168d,0.185d,0.195d,0.207d,0.220d,0.231d,0.242d)
$treasuryNonBhg = @(0.150d,0.154d,0.147d,0.160d,0.172d,0.179d,0.186d,0.193d,0.200d,0.208d)
$cycleNii = @(0d,0d,-0.109d,0d,0d,0d,0d,0d,0d,0d)
$probabilities = [ordered]@{ A = 0.65d; B = 0.25d; C = 0.09d; D = 0.01d }

if (1.10d * 1.10d -ne 1.21d -or $discountRate -ne 0.0946d) {
    throw 'Decimal discount arithmetic check failed.'
}
if ($probabilities.A + $probabilities.B + $probabilities.C + $probabilities.D -ne 1d) {
    throw 'Outcome probabilities do not sum to one.'
}

function Blend-FirstPeriod([decimal]$annual, [decimal]$q4Annualized, [int]$year) {
    if ($year -eq 1) { return $annual * (1d - $firstStub) + $q4Annualized * $firstStub }
    $annual
}

function Get-AssetTotal($balance) {
    $balance.Loans - $balance.Allowance + $balance.HeldForSale + $balance.Securities +
        $balance.Cash + $balance.Premises + $balance.Boli + $balance.OperatingAssets +
        $balance.BhgInvestment + $balance.Intangible + $goodwill
}

function Get-Outcome([string]$id, $inputSet, [decimal]$rate, [switch]$NoBorrow, [switch]$Freeze) {
    if ($id -eq 'D') {
        $q3TangibleAssets = 130.685d - 3.484d - 0.999d
        $resolutionCosts = 0.850d
        $residual = $q3TangibleAssets * (1d - $inputSet.ResolutionHaircut) -
            116.075d - $preferred - $minority - $resolutionCosts
        $resolutionDiscount = (1d + $rate) * (1d + $rate) * (1d + $rate)
        $unfloored = $residual / $shares / $resolutionDiscount
        return [pscustomobject]@{
            ID = $id; Unfloored = $unfloored; PerShare = [math]::Max(0d,$unfloored); Residual = $residual
        }
    }

    $loanGrowth = $aLoanGrowth
    $depositGrowth = $aDepositGrowth
    $lossRates = $aLoss
    $staffGrowth = $staffA
    $wealthFlows = $wealthFlowA
    $franchiseLoss = $id -eq 'B'
    if ($franchiseLoss) {
        $loanGrowth = $bLoanGrowth
        $depositGrowth = $bDepositGrowth
        $lossRates = $bLoss
        $staffGrowth = $staffB
        $wealthFlows = $wealthFlowB
    }
    $borrowingShare = $debtShare
    if ($NoBorrow) { $borrowingShare = 0d }
    $open = $starting.Clone()
    $open.Debt = $parentDebt
    $open.Assets = Get-AssetTotal $open
    $open.Wholesale = $open.Assets - $open.Deposits - $open.OperatingLiabilities -
        $open.Debt - $open.Common - $preferred - $minority
    $plannedCommon = $open.Common
    $open.Rwa = $priorRwa
    $open.Aum = 35d
    $staff = 8.649d
    $compPerStaff = 0.189d
    $discountFactor = 1d
    $pvCash = 0d
    $rows = @()
    $previousRevenue = 5.055d

    for ($index = 0; $index -lt 10; $index++) {
        $period = $index + 1
        $b = @{}
        $growthFade = (10d - [decimal]$index) / 10d
        $grossLoanGrowth = $loanGrowth[$index] + $inputSet.LoanGrowthShift * $growthFade
        $grossDepositGrowth = $depositGrowth[$index] + 0.83d * $inputSet.LoanGrowthShift * $growthFade
        if ($period -eq 1) {
            $grossLoanGrowth = Blend-FirstPeriod $grossLoanGrowth 0.16d $period
            $grossDepositGrowth = Blend-FirstPeriod $grossDepositGrowth 0.15d $period
        }
        $b.Loans = $open.Loans * (1d + $grossLoanGrowth)
        $b.Deposits = $open.Deposits * (1d + $grossDepositGrowth)
        $avgLoans = ($open.Loans + $b.Loans) / 2d
        $avgDeposits = ($open.Deposits + $b.Deposits) / 2d
        $b.Aum = $open.Aum * (1d + $wealthFlows[$index] + $wealthMarket[$index])
        $avgAum = ($open.Aum + $b.Aum) / 2d
        $b.Securities = 0.20d * $b.Deposits
        $b.Cash = $inputSet.CashFloor * $b.Deposits
        $b.HeldForSale = 0.0074d * $b.Loans
        $b.Boli = $open.Boli * 1.030d
        $b.Allowance = $reserveTargets[$index] * $b.Loans

        $amortization = [math]::Min([decimal]$open.Intangible,[decimal](Blend-FirstPeriod $intangibleAmort[$index] 0.180d $period))
        $b.Intangible = $open.Intangible - $amortization
        $expectedBhgFee = $bhgEarnings[$index] * $inputSet.BhgFactor
        $bhgLoss = 0d
        $bhgPayout = 0.86d
        if ($id -eq 'C') {
            if ($period -eq 2) { $bhgLoss = 0.210d }
            if ($period -gt 1) { $expectedBhgFee = 0.008d; $bhgPayout = 0.30d }
        }
        $bhgFee = Blend-FirstPeriod $expectedBhgFee 0.148d $period
        $b.BhgInvestment = $open.BhgInvestment + $bhgFee * (1d - $bhgPayout) - $bhgLoss
        $b.OperatingAssets = (5.525d / 103.036d) * $b.Deposits
        $b.OperatingLiabilities = (2.468d / 103.036d) * $b.Deposits
        $deltaWc = ($b.OperatingAssets - $b.OperatingLiabilities + $b.HeldForSale) -
            ($open.OperatingAssets - $open.OperatingLiabilities + $open.HeldForSale)

        $b.Rwa = $open.Rwa + $inputSet.RwaFactor *
            (0.935d * ($b.Loans - $open.Loans) + 0.22d * ($b.Securities - $open.Securities))
        $cetTarget = $capitalTargets[$index] + $inputSet.CapitalTargetShift
        if ($franchiseLoss) { $cetTarget += 0.0010d }
        $targetCommon = $cetTarget * $b.Rwa + $aoci * (1d - $capitalAoci[$index]) -
            $cetBridge + $goodwill + $b.Intangible
        $netInvestment = ($targetCommon - $plannedCommon) / (1d - $debtShare)
        $plannedCommon = $targetCommon
        $netBorrow = $borrowingShare * $netInvestment
        $b.Debt = $open.Debt + $netBorrow
        $b.Common = $open.Common + $netInvestment - $netBorrow

        # Forecast PPE first on the loan-led activity proxy. The freeze case
        # solves for closing funding and revenue with exact P5 revenue ratios.
        $activity = 0.73d * ($avgLoans / 92.0d) + 0.27d * ($avgDeposits / 105.0d)
        $activityRevenue = 5.30d * $activity
        $capex = Blend-FirstPeriod ($inputSet.CapexRate * $activityRevenue) 0.081d $period
        $coreDa = Blend-FirstPeriod (0.016d * $activityRevenue) 0.078d $period
        $daa = $coreDa + $amortization
        $b.Premises = $open.Premises + $capex - $coreDa
        $b.Assets = Get-AssetTotal $b
        $b.Wholesale = $b.Assets - $b.Deposits - $b.OperatingLiabilities - $b.Debt - $b.Common - $preferred - $minority
        $rawWholesale = $b.Wholesale
        $baseCash = $b.Cash
        $minimumWholesale = 0.035d * $b.Deposits
        if ($b.Wholesale -lt $minimumWholesale) {
            $b.Cash += $minimumWholesale - $b.Wholesale
            $b.Assets = Get-AssetTotal $b
            $b.Wholesale = $minimumWholesale
        }

        $loanYield = $loanYields[$index] + $inputSet.LoanYieldShift
        $depCost = $weightedDepositRates[$index] + $inputSet.DepositRateShift
        $ibMix = 1d - $noninterestDepositMix[$index]
        if ($franchiseLoss) { $depCost += 0.0013d; $ibMix += 0.012d }
        $interestBearingDepositRate = $depCost / $ibMix
        $noninterestDeposits = $avgDeposits * (1d - $ibMix)
        $bankLoanInterest = 0d
        $chargeoffs = 0d
        $loss = $lossRates[$index] + $inputSet.LossRateShift
        for ($category = 0; $category -lt 3; $category++) {
            $portfolio = $avgLoans * $p4BalanceLoanBases[$category] / 89.808d
            $bankLoanInterest += $portfolio * ($loanYield + $loanYieldOffsets[$category])
            $lossWeight = @(1.10d,0.75d,1.06d)[$category]
            $chargeoffs += $portfolio * $loss * $lossWeight
        }
        $depositInterest = ($avgDeposits - $noninterestDeposits) * $interestBearingDepositRate
        $avgSecurities = ($open.Securities + $b.Securities) / 2d
        $avgCash = ($open.Cash + $b.Cash) / 2d
        $avgWholesale = ($open.Wholesale + $b.Wholesale) / 2d
        $markInterest = [math]::Min($openingCreditMark,$markAccretion[$index])
        $quarterLoanMark = 0.115d
        $markInterest = Blend-FirstPeriod $markInterest $quarterLoanMark $period
        $totalNii = $bankLoanInterest + $markInterest + $avgSecurities * $securitiesYield[$index] +
            $avgCash * $cashYield[$index] + ($open.HeldForSale + $b.HeldForSale) / 2d * $loanYield -
            $depositInterest - $avgWholesale * ($fedAndFtp[$index] + $wholesaleSpreads[$index]) + $cycleNii[$index]

        $bankNii = 0.980d * $bankLoanInterest + $markInterest - 0.875d * $depositInterest +
            $fedAndFtp[$index] * (0.875d * $avgDeposits - 0.980d * $avgLoans) + $cycleNii[$index]
        $wealthNii = $avgDeposits * 0.030d * ($fedAndFtp[$index] - 0.028d)
        $treasuryNii = $totalNii - $bankNii - $wealthNii
        $feePrice = 0.970d
        if ($franchiseLoss) { $feePrice -= 0.046d }
        $coreFee = 0.336d * ($avgDeposits / 103.0d) * $feePrice
        $capitalMarketsFee = 0.068d * ($avgLoans / 89.808d) * $marketActivity[$index]
        $mortgageFee = 0.032d * ($avgLoans / 89.808d) * $mortgageVolumes[$index]
        $otherBankFee = 0.124d * $activity
        $bankFees = ($coreFee + $capitalMarketsFee + $mortgageFee + $otherBankFee) * $inputSet.FeeFactor
        $wealthFees = ($avgAum * 0.0071d + 0.087d * $activity * $marketActivity[$index]) * $inputSet.FeeFactor
        $corpFees = $treasuryNonBhg[$index] * $inputSet.FeeFactor + $bhgFee
        if ($period -eq 1) {
            $totalNiiBeforeStub = $bankNii + $wealthNii + $treasuryNii
            $stubNiiDifference = (4.072d - $totalNiiBeforeStub) * $firstStub
            $bankNii += 0.84d * $stubNiiDifference
            $wealthNii += 0.01d * $stubNiiDifference
            $treasuryNii += 0.15d * $stubNiiDifference
            $bankFees = Blend-FirstPeriod $bankFees 0.572d $period
            $wealthFees = Blend-FirstPeriod $wealthFees 0.350d $period
            $corpFees = Blend-FirstPeriod $corpFees 0.302d $period
        }
        $totalNii = $bankNii + $wealthNii + $treasuryNii
        $bankRevenue = $bankNii + $bankFees
        $wealthRevenue = $wealthNii + $wealthFees
        $corporateRevenue = $treasuryNii + $corpFees
        $revenue = $bankRevenue + $wealthRevenue + $corporateRevenue

        if ($Freeze -and $period -gt 5) {
            $anchor = $rows[4]
            $capexRatio = $anchor.Capex / $anchor.Revenue
            $daRatio = $anchor.Da / $anchor.Revenue
            $wcRatio = $anchor.WorkingCapital / $anchor.Revenue
            $netRatio = $capexRatio - $daRatio + $wcRatio
            $priorInvestment = $capex - $daa + $deltaWc
            $unitFundingCost = ($fedAndFtp[$index] + $wholesaleSpreads[$index]) / 2d
            $unitCashYield = $cashYield[$index] / 2d
            $fixedRevenue = $revenue + $unitFundingCost * $b.Wholesale -
                $unitCashYield * ($b.Cash - $baseCash)
            $frozenRevenue = ($fixedRevenue - $unitFundingCost * ($rawWholesale - $priorInvestment)) /
                (1d + $unitFundingCost * $netRatio)
            if (($rawWholesale + $netRatio * $frozenRevenue - $priorInvestment) -lt $minimumWholesale) {
                $frozenRevenue = ($fixedRevenue - $unitFundingCost * $minimumWholesale +
                    $unitCashYield * ($minimumWholesale - $rawWholesale + $priorInvestment)) /
                    (1d + $unitCashYield * $netRatio)
            }
            $capex = $capexRatio * $frozenRevenue
            $daa = $daRatio * $frozenRevenue
            $coreDa = $daa - $amortization
            $deltaWc = $wcRatio * $frozenRevenue
            $b.OperatingAssets = $open.OperatingAssets + $deltaWc +
                ($b.OperatingLiabilities - $open.OperatingLiabilities) - ($b.HeldForSale - $open.HeldForSale)
            $b.Premises = $open.Premises + $capex - $coreDa
            $revision = $capex - $daa + $deltaWc - $priorInvestment
            $b.Wholesale = [math]::Max($minimumWholesale, $rawWholesale + $revision)
            $b.Cash = $baseCash + [math]::Max(0d, $minimumWholesale - $rawWholesale - $revision)
            $b.Assets = Get-AssetTotal $b
            $treasuryNii += $frozenRevenue - $revenue
            $totalNii += $frozenRevenue - $revenue
            $corporateRevenue += $frozenRevenue - $revenue
            $revenue = $frozenRevenue
        }

        $endStaff = $staff * (1d + $staffGrowth[$index])
        $compPerStaff *= 1.029d
        $salary = Blend-FirstPeriod ((($staff + $endStaff) / 2d) * $compPerStaff) 1.624d $period
        $staff = $endStaff
        $sbc = 0.090d * $salary
        $nonStaffCash = 0.925d * (0.50d + 0.50d * $activity) * (1d + 0.024d * $period)
        $transition = 0d
        $netCostSavings = [math]::Min(0.145d,0.047d * $period)
        if ($period -eq 1) { $transition = $inputSet.ConversionExpense }
        if ($franchiseLoss) {
            $netCostSavings *= 0.53d
            if ($period -le 3) { $transition += 0.065d }
        }
        $otherCost = Blend-FirstPeriod ($nonStaffCash - $netCostSavings + $coreDa + $amortization + $transition) 1.396d $period
        $costs = $salary * $inputSet.ExpenseFactor + $otherCost * $inputSet.ExpenseFactor
        $sbc *= $inputSet.ExpenseFactor
        $provision = $chargeoffs + $b.Allowance - $open.Allowance + 0.008d * $activity
        if ($franchiseLoss -and $period -eq 2) { $provision += 0.027d }
        if ($id -eq 'C' -and $period -eq 2) { $provision += 0.045d }
        $operatingProfit = $revenue - $costs - $provision - $bhgLoss
        if ($Freeze -and $period -gt 5) {
            $operatingProfit = $revenue * $rows[4].Margin
            $costs = $revenue - $provision - $bhgLoss - $operatingProfit
        }
        $interest = $open.Debt * $inputSet.ParentCoupon
        $pbt = $operatingProfit - $interest
        $taxRate = 0.223d + $inputSet.TaxShift
        if ($period -eq 1) { $taxRate = Blend-FirstPeriod (0.205d + $inputSet.TaxShift) 0.225d $period }
        if ($period -eq 2) { $taxRate = 0.214d + $inputSet.TaxShift }
        $tax = $pbt * $taxRate
        $taxTiming = $cashTaxTiming[$index]
        $preferredDividend = 0.060d
        $commonIncome = $pbt - $tax - $preferredDividend - 0.001d
        $otherReinvestment = $netInvestment - $capex + $daa - $deltaWc + $taxTiming
        $ownerCash = $commonIncome + $daa - $capex - $deltaWc - $otherReinvestment + $taxTiming + $netBorrow
        $assetCheck = $b.Assets - ($b.Deposits + $b.Wholesale + $b.OperatingLiabilities + $b.Debt + $b.Common + $preferred + $minority)
        $equityCheck = $b.Common - ($open.Common + $commonIncome - $ownerCash)
        if ([math]::Abs([decimal]$assetCheck) -gt 0.000001d -or
            [math]::Abs([decimal]$equityCheck) -gt 0.000001d) { throw "Balance-sheet check failed on $id year $period" }
        $discountFactor *= 1d + $rate
        $pv = $ownerCash / $discountFactor
        $pvCash += $pv
        $cet1 = $b.Common - $goodwill - $b.Intangible - $aoci * (1d - $capitalAoci[$index]) + $cetBridge
        $segmentBankCost = $costs * 0.398d
        $segmentWealthCost = $costs * 0.079d
        $rows += [pscustomobject]@{
            ID=$id; Period=$period; Loans=$b.Loans; Allowance=$b.Allowance; Securities=$b.Securities;
            Cash=$b.Cash; Premises=$b.Premises; Intangible=$b.Intangible; Assets=$b.Assets;
            OtherAssets=$b.Assets-$b.Loans+$b.Allowance-$b.Securities-$b.Cash-$b.Premises-$b.Intangible;
            Deposits=$b.Deposits; Wholesale=$b.Wholesale; Debt=$b.Debt; OtherLiabilities=$b.OperatingLiabilities;
            CommonEquity=$b.Common; Rwa=$b.Rwa; Cet1=$cet1/$b.Rwa; Aum=$b.Aum; Nii=$totalNii;
            Banking=$bankRevenue; Wealth=$wealthRevenue; Corporate=$corporateRevenue; Bhg=$bhgFee;
            BankingPbt=$bankRevenue-$segmentBankCost-0.98d*$provision;
            WealthPbt=$wealthRevenue-$segmentWealthCost;
            CorporatePbt=$corporateRevenue-($costs-$segmentBankCost-$segmentWealthCost)-0.02d*$provision-$bhgLoss-$interest;
            Revenue=$revenue; Growth=$revenue/$previousRevenue-1d; Margin=$operatingProfit/$revenue;
            Salaries=$salary*$inputSet.ExpenseFactor; OtherExpense=$costs-$salary*$inputSet.ExpenseFactor;
            Sbc=$sbc; Staff=$staff; NoninterestExpense=$costs; Provision=$provision; BhgLoss=$bhgLoss;
            Interest=$interest; Pbt=$pbt; Tax=$tax; TaxTiming=$taxTiming; Preferred=$preferredDividend;
            CommonIncome=$commonIncome; Da=$daa; Capex=$capex; WorkingCapital=$deltaWc;
            OtherInvestment=$otherReinvestment; NetInvestment=$netInvestment; NetBorrow=$netBorrow;
            OwnerCash=$ownerCash; PvCash=$pv; ActivityRevenue=$activityRevenue; BalanceCheck=$assetCheck
        }
        $previousRevenue = $revenue
        $open = $b
    }

    $last = $rows[-1]
    $g = $inputSet.TerminalGrowth
    if ($rate -le $g) { throw 'Discount rate must exceed perpetual growth.' }
    $termNopat = $last.Revenue * $last.Margin * (1d + $g) * (1d - $taxRate)
    $termIncome = $termNopat - $open.Debt * $inputSet.ParentCoupon * (1d - $taxRate) - 0.061d
    $termReinvestment = $termNopat * $g / $rate
    $termBorrowing = $borrowingShare * $termReinvestment
    $termCash = $termIncome - $termReinvestment + $termBorrowing
    $terminalValue = $termCash / ($rate - $g)
    $pvTerminal = $terminalValue / $discountFactor
    $perShare = ($pvCash + $pvTerminal + $excessAssets) / $shares
    [pscustomobject]@{
        ID=$id; Unfloored=$perShare; PerShare=[math]::Max(0d,$perShare); CashPv=$pvCash; TerminalPv=$pvTerminal;
        TerminalNopat=$termNopat; TerminalIncome=$termIncome; TerminalReinvestment=$termReinvestment;
        TerminalBorrow=$termBorrowing; TerminalCash=$termCash; TerminalValue=$terminalValue;
        ReinvestmentShare=$g/$rate; Rows=$rows;
        OpeningAssets=(Get-AssetTotal $starting); OpeningCommon=$starting.Common
    }
}

function Get-Weighted($inputSet, [decimal]$rate) {
    $weighted = 0d
    foreach ($id in $probabilities.Keys) {
        $weighted += (Get-Outcome $id $inputSet $rate).PerShare * $probabilities[$id]
    }
    $weighted
}

$inputs = $baseAssumptions.Clone()
if (-not $UseInitialAssumptions) {
    foreach ($key in $finalChanges.Keys) { $inputs[$key] = $finalChanges[$key] }
}
if ($InputName) {
    if (-not $inputs.ContainsKey($InputName)) { throw "Unknown input $InputName" }
    $inputs[$InputName] = $InputValue
}
'r={0:P2}; L={1:P5}; g={2:P2}; shares={3}; opening common={4:F4}; assets={5:F4}' -f
    $discountRate,$debtShare,$inputs.TerminalGrowth,$shares,$starting.Common,(Get-AssetTotal $starting)
$result = @()
foreach ($id in $probabilities.Keys) {
    $current = Get-Outcome $id $inputs $discountRate
    $lower = Get-Outcome $id $inputs ($discountRate - 0.01d)
    $higher = Get-Outcome $id $inputs ($discountRate + 0.01d)
    $noNewDebt = Get-Outcome $id $inputs $discountRate -NoBorrow
    $frozen = Get-Outcome $id $inputs $discountRate -Freeze
    $result += $current
    '{0}: {1:F4} (unfloored {2:F4}) | minus 100bp {3:F3} | plus 100bp {4:F3} | no debt {5:F3} | frozen {6:F3}' -f
        $id,$current.PerShare,$current.Unfloored,$lower.PerShare,$higher.PerShare,$noNewDebt.PerShare,$frozen.PerShare
    if ($id -ne 'D') {
        ' P1 / P5 / P10 revenue: {0:F4} / {1:F4} / {2:F4}; PV cash {3:F4}, PV terminal {4:F4}' -f
            $current.Rows[0].Revenue,$current.Rows[4].Revenue,$current.Rows[9].Revenue,$current.CashPv,$current.TerminalPv
        ' P11 NOPAT {0:F4}, common NI {1:F4}, investment {2:F4}, borrowing {3:F4}, owner CF {4:F4}, TV {5:F4}; reinvestment {6:P3}' -f
            $current.TerminalNopat,$current.TerminalIncome,$current.TerminalReinvestment,
            $current.TerminalBorrow,$current.TerminalCash,$current.TerminalValue,$current.ReinvestmentShare
        if ($Schedules) { $current.Rows | Format-Table Period,Revenue,Growth,Margin,CommonIncome,NetInvestment,OwnerCash,PvCash -AutoSize }
        if ($ExportSchedules) { $current.Rows | Export-Csv (Join-Path $PSScriptRoot ("02-model-" + $id + "-schedules.csv")) -NoTypeInformation }
    }
}
$weighted = 0d
foreach ($item in $result) { $weighted += $item.PerShare * $probabilities[$item.ID] }
'Probability-weighted common value: {0:F5}' -f $weighted

if ($Sensitivity) {
    $results = foreach ($key in $ranges.Keys) {
        $lowInput = $inputs.Clone()
        $highInput = $inputs.Clone()
        $lowInput[$key] = $ranges[$key][0]
        $highInput[$key] = $ranges[$key][1]
        $lowVal = Get-Weighted $lowInput $discountRate
        $highVal = Get-Weighted $highInput $discountRate
        [pscustomobject]@{
            Input=$key; Low=$ranges[$key][0]; High=$ranges[$key][1];
            ValueLow=[math]::Round($lowVal,4); ValueHigh=[math]::Round($highVal,4);
            Span=[math]::Round([math]::Abs([decimal]($highVal-$lowVal)),4)
        }
    }
    $results | Sort-Object Span -Descending | Format-Table -AutoSize
}
