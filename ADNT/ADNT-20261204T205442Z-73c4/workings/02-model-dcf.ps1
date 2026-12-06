param(
    [string]$Assumption = '',
    [decimal]$Level = 0,
    [switch]$Export,
    [switch]$SummaryOnly,
    [switch]$Original
)
$ErrorActionPreference = 'Stop'

# Rates and dates. Published percentages are entered as decimals.
[decimal]$treasury = 0.0508
[decimal]$erp = 0.0462
[decimal]$growth = 0.025
$valuationDate = [datetime]'2026-12-04'
$fiscalYearEnd = [datetime]'2027-09-30'
[decimal]$shares = 76.090776
[decimal]$oldRoic = 0.0670759436107321509777171442

# September 2026 balance sheet and December open. USD millions throughout.
$filed = @{ Cash = [decimal]886; FaceDebt = [decimal]2383; DebtFees = [decimal]31;
    ParentEquity = [decimal]1634; Minority = [decimal]381; HeldForSale = [decimal]20;
    Receivables = [decimal]1975; Inventory = [decimal]690; OtherCurrent = [decimal]495;
    Payables = [decimal]2654; AccruedPayroll = [decimal]404; OtherCurrentLiability = [decimal]656;
    PPandE = [decimal]1401; Goodwill = [decimal]1808; Intangibles = [decimal]290;
    Affiliates = [decimal]267; OtherNoncurrent = [decimal]986; OtherNoncurrentLiability = [decimal]639;
    OperatingLease = [decimal]267; CurrentLease = [decimal]88; Pension = [decimal]98;
    LaunchCurrent = [decimal]241; LaunchLong = [decimal]199 }
[decimal]$minimumCash = 350
[decimal]$ringFence = 100
[decimal]$novemberDebtPaydown = 25
[decimal]$novemberPremium = 1
[decimal]$stubOperatingCash = -32
[decimal]$stubNetPPandE = 4
[decimal]$stubAmortization = 8
[decimal]$stubCoreWC = 16
[decimal]$stubLaunch = 12
[decimal]$stubAffiliateRetention = 9
[decimal]$stubPensionFunding = 2

# Forecast controls. Variable cost rates anchor to Note 17's FY2026 cost categories.
$regionNames = 'Americas', 'EMEA', 'Asia'
$history = @(
    @{ Sales = [decimal]7369; Materials = [decimal]4795; Labor = [decimal]1967; Admin = [decimal]208; FixedLabor = [decimal]0.36; Dep = [decimal]123; Capex = [decimal]139 },
    @{ Sales = [decimal]4742; Materials = [decimal]2900; Labor = [decimal]1541; Admin = [decimal]193; FixedLabor = [decimal]0.40; Dep = [decimal]112; Capex = [decimal]114 },
    @{ Sales = [decimal]3148; Materials = [decimal]2197; Labor = [decimal]448; Admin = [decimal]119; FixedLabor = [decimal]0.31; Dep = [decimal]51; Capex = [decimal]58 }
)
[decimal[]]$fy27Sales = 7220, 4510, 3260
[decimal[]]$fy28OpeningAnnualized = 7390, 4500, 3440
[decimal[]]$fy27Prices = 873, 803, 698
[decimal[]]$fy28OpeningPrices = 885, 810, 707
[decimal]$eliminationFraction = 91 / [decimal]15259
[decimal[]]$americasMarket = 18.2, 18.55, 18.7, 18.9, 19.1, 19.25, 19.4, 19.55, 19.75, 20.0
[decimal[]]$emeaMarket = 18.0, 18.3, 18.45, 18.65, 18.9, 19.1, 19.25, 19.4, 19.55, 19.7
[decimal[]]$asiaMarket = 56.4, 57.15, 57.85, 58.6, 59.0, 60.05, 61.15, 62.25, 63.2, 64.3
[decimal[]]$industryCycle = 1, 0.8, 0.88, 0.95, 1, 1, 1, 1, 1, 1
[decimal[]]$platformMixCycle = 1, 0.9625, 0.98, 0.995, 1, 1, 1, 1, 1, 1
[decimal[]]$firstTransition = 0, 0.14, 0.43, 0.75, 1
[decimal[]]$latePriceTransition = 0.20, 0.40, 0.60, 0.80, 1
[decimal[]]$fixedIndex = 1.012, 1.027, 1.041, 1.054, 1.068, 1.083, 1.099, 1.115, 1.131, 1.148
[decimal[]]$costReviewRamp = 0, 0, 0.15, 0.3, 0.45, 0.65, 0.8, 0.9, 0.97, 1
[decimal[]]$acquiredAmortization = 46, 43, 42, 40, 33, 28, 22, 17, 10, 6
[decimal[]]$sharedAffiliatePayout = 0.56, 0.55, 0.64, 0.72, 0.77, 0.79, 0.80, 0.80, 0.80, 0.80
[decimal[]]$sharedTaxShield = 5, 0, 3, 5, 6, 6, 5, 0, 0, 0

# Independently override a named input for the range tests.
[decimal]$materialRetentionDelta = 0
[decimal]$shareScale = 1
[decimal]$priceScale = 1
[decimal]$refinanceSpreadDelta = 0
[decimal]$taxFloor = 0.00525
[decimal]$taxIncrement = 0.145
[decimal]$capexDelta = 0
[decimal]$coreWCDelta = 0
[decimal]$launchDelta = 0
[decimal]$affiliatePayoutDelta = 0
[decimal]$affiliateIncomeScale = 1
[decimal]$minorityRate = 0.0078
[decimal]$depnDelta = 0
[decimal]$corporateReset = 0
[decimal]$stressDepth = 0.20
[decimal]$restructuringScale = 1
[decimal]$nciPayout = 1

$cases = @(
    @{ ID = 'A'; Name = 'Network Renewal'; Probability = [decimal]0.60; P5Target = [decimal]17400; P10Target = [decimal]20000;
       Share5 = [decimal[]](0.482, 0.308, 0.093); Share10 = [decimal[]](0.480, 0.303, 0.097);
       Price5 = [decimal[]](925, 845, 750); Price10 = [decimal[]](1005, 905, 815);
       SharePath = [decimal[]](0.20, 0.40, 0.60, 0.80, 1);
       Material5 = [decimal[]](0.002, 0.005, 0.007); Material10 = [decimal[]](0.011, 0.014, 0.018);
       LaborReset5 = [decimal[]](0.98, 0.87, 1.03); LaborReset10 = [decimal[]](1.04, 0.91, 1.12);
       Admin5 = [decimal[]](0.0275, 0.0370, 0.0370); Admin10 = [decimal[]](0.028, 0.0375, 0.0375);
       Restruct = [decimal[]](98, 128, 95, 74, 58, 56, 56, 58, 60, 62);
       Capex = [decimal[]](0.0210,0.0200,0.0190,0.0200,0.0200,0.0198,0.0197,0.0197,0.0197,0.0197);
       CoreWC = [decimal[]](-0.045,-0.038,-0.040,-0.042,-0.044,-0.044,-0.044,-0.044,-0.044,-0.044);
       Launch = [decimal[]](0.028,0.038,0.034,0.030,0.029,0.029,0.029,0.0285,0.028,0.028);
       Affiliate = [decimal[]](72,49,61,74,82,84,86,88,90,92);
       Interest = [decimal[]](0.078,0.078,0.077,0.077,0.076,0.076,0.075,0.074,0.074,0.074) },
    @{ ID = 'B'; Name = 'Platform Conquests'; Probability = [decimal]0.15; P5Target = [decimal]20600; P10Target = [decimal]26800;
       Share5 = [decimal[]](0.540, 0.342, 0.118); Share10 = [decimal[]](0.575, 0.350, 0.139);
       Price5 = [decimal[]](950, 880, 780); Price10 = [decimal[]](1050, 975, 885);
       SharePath = [decimal[]](0.30, 0.56, 0.76, 0.90, 1);
       Material5 = [decimal[]](0.009, 0.012, 0.014); Material10 = [decimal[]](0.023, 0.027, 0.031);
       LaborReset5 = [decimal[]](1.09, 0.98, 1.19); LaborReset10 = [decimal[]](1.18, 1.10, 1.41);
       Admin5 = [decimal[]](0.027, 0.0365, 0.0375); Admin10 = [decimal[]](0.028, 0.0365, 0.037);
       Restruct = [decimal[]](98, 135, 107, 89, 75, 75, 77, 81, 85, 89);
       Capex = [decimal[]](0.0210,0.0210,0.0230,0.0240,0.0240,0.0235,0.0230,0.0224,0.0218,0.0212);
       CoreWC = [decimal[]](-0.045,-0.037,-0.038,-0.039,-0.040,-0.040,-0.040,-0.040,-0.040,-0.040);
       Launch = [decimal[]](0.028,0.039,0.038,0.037,0.035,0.034,0.033,0.032,0.031,0.030);
       Affiliate = [decimal[]](72,52,70,87,102,110,117,123,129,134);
       Interest = [decimal[]](0.078,0.078,0.077,0.076,0.074,0.073,0.072,0.072,0.072,0.072) },
    @{ ID = 'C'; Name = 'Network Erosion'; Probability = [decimal]0.20; P5Target = [decimal]13000; P10Target = [decimal]12200;
       Share5 = [decimal[]](0.424, 0.234, 0.0605); Share10 = [decimal[]](0.376, 0.194, 0.0445);
       Price5 = [decimal[]](896, 790, 705); Price10 = [decimal[]](950, 820, 750);
       SharePath = [decimal[]](0.40, 0.68, 0.87, 0.98, 1);
       Material5 = [decimal[]](0.005, 0.009, 0.008); Material10 = [decimal[]](0.014, 0.016, 0.020);
       LaborReset5 = [decimal[]](0.90, 0.75, 0.83); LaborReset10 = [decimal[]](0.79, 0.60, 0.65);
       Admin5 = [decimal[]](0.0290, 0.043, 0.041); Admin10 = [decimal[]](0.029, 0.041, 0.040);
       Restruct = [decimal[]](98, 156, 139, 116, 97, 84, 69, 59, 52, 49);
       Capex = [decimal[]](0.0210,0.0190,0.0170,0.0167,0.0170,0.0170,0.0172,0.0175,0.0179,0.0183);
       CoreWC = [decimal[]](-0.045,-0.035,-0.036,-0.036,-0.037,-0.037,-0.038,-0.038,-0.038,-0.038);
       Launch = [decimal[]](0.028,0.038,0.033,0.030,0.027,0.026,0.025,0.024,0.023,0.023);
       Affiliate = [decimal[]](72,46,47,53,57,53,50,48,48,49);
       Interest = [decimal[]](0.078,0.080,0.081,0.083,0.086,0.091,0.090,0.087,0.085,0.085) }
)

# A distressed estate illustration assumes the finance break follows a concentrated shock.
[decimal]$defaultProbability = 0.05
[decimal]$distressCash = 400
[decimal]$distressReceivablesRecovery = 0.75
[decimal]$distressInventoryRecovery = 0.40
[decimal]$distressPPandERecovery = 0.45
[decimal]$distressAffiliateRecovery = 0.65
[decimal]$distressOtherAssetsRecovery = 0.20
[decimal]$distressAllowedTradeClaims = 0.65
[decimal]$estateExpense = 150

if (([decimal]1.05 * [decimal]1.05) -ne [decimal]1.1025) { throw 'Known discount factor failed.' }

# Model revisions are shown separately so the original ranking can be rerun.
if (-not $Original) {
    # Adient's nine-month filing confirms cash tax exposure despite group losses elsewhere.
    # This moves P1 closer to the $105m-$115m company FY2027 cash-tax bracket.
    $taxFloor = [decimal]0.00565
}

switch ($Assumption) {
    '' { }
    'Material' { $materialRetentionDelta = $Level }
    'Share' { $shareScale = $Level }
    'Price' { $priceScale = $Level }
    'Refinance' { $refinanceSpreadDelta = $Level }
    'TaxFloor' { $taxFloor = $Level }
    'TaxIncrement' { $taxIncrement = $Level }
    'Capex' { $capexDelta = $Level }
    'CoreWC' { $coreWCDelta = $Level }
    'Launch' { $launchDelta = $Level }
    'AffiliatePayout' { $affiliatePayoutDelta = $Level }
    'AffiliateIncome' { $affiliateIncomeScale = $Level }
    'Minority' { $minorityRate = $Level }
    'Depreciation' { $depnDelta = $Level }
    'Corporate' { $corporateReset = $Level }
    'Downturn' { $stressDepth = $Level }
    'Restructuring' { $restructuringScale = $Level }
    'TerminalGrowth' { $growth = $Level }
    'CashReserve' { $ringFence = $Level }
    default { throw "Unknown assumption '$Assumption'." }
}

[decimal]$rate = $treasury + $erp
[decimal]$openingFaceDebt = $filed.FaceDebt - $novemberDebtPaydown
[decimal]$valuationCash = $filed.Cash - $novemberDebtPaydown - $novemberPremium + $stubOperatingCash
[decimal]$excess = [math]::Max([decimal]0, $valuationCash - $minimumCash - $ringFence)
[decimal]$filedExcess = [math]::Max([decimal]0, $filed.Cash - $minimumCash - $ringFence)
[decimal]$investedCapital = $filed.FaceDebt - $filed.DebtFees + $filed.ParentEquity + $filed.Minority - $filedExcess - $filed.HeldForSale
[decimal]$debtShare = $filed.FaceDebt / $investedCapital
[decimal]$filedCoreWC = $filed.Receivables + $filed.Inventory + $filed.OtherCurrent - $filed.LaunchCurrent - $filed.Payables - $filed.AccruedPayroll - $filed.OtherCurrentLiability + $filed.CurrentLease
[decimal]$otherOperating = $filed.OtherNoncurrent - $filed.LaunchLong - $filed.OperatingLease - ($filed.OtherNoncurrentLiability - ($filed.OperatingLease - $filed.CurrentLease))
[decimal]$fromDecToFiscalEnd = [decimal]($fiscalYearEnd - $valuationDate).Days / [decimal]365
[decimal]$fromFiscalEndToP1 = [decimal]1 - $fromDecToFiscalEnd
[decimal]$fiscalRevenue = ($fy27Sales[0] + $fy27Sales[1] + $fy27Sales[2]) * (1 - $eliminationFraction)
[decimal]$fy28OpeningRevenue = ($fy28OpeningAnnualized[0] + $fy28OpeningAnnualized[1] + $fy28OpeningAnnualized[2]) * (1 - $eliminationFraction)
$market = @($americasMarket, $emeaMarket, $asiaMarket)

function Mix([decimal]$First, [decimal]$Last, [decimal]$Weight) {
    return $First + ($Last - $First) * $Weight
}

function Get-Tax([decimal]$Sales, [decimal]$OperatingProfit, [decimal]$Interest, [decimal]$Shield) {
    return [math]::Max([decimal]0, $Sales * $taxFloor + [math]::Max([decimal]0, $OperatingProfit - $Interest) * $taxIncrement - $Shield)
}

function Invoke-Case($Case, [decimal]$DiscountRate, [bool]$NoBorrow, [bool]$HoldRatios) {
    $project = [System.Collections.Generic.List[object]]::new()
    [decimal]$openingDebt = $openingFaceDebt
    [decimal]$coreWC = $filedCoreWC + $stubCoreWC
    [decimal]$launchWC = $filed.LaunchCurrent + $filed.LaunchLong + $stubLaunch
    [decimal]$ppe = $filed.PPandE + $stubNetPPandE
    [decimal]$intangible = $filed.Intangibles - $stubAmortization
    [decimal]$affiliateAsset = $filed.Affiliates + $stubAffiliateRetention
    [decimal]$pension = $filed.Pension - $stubPensionFunding
    [decimal]$opCash = $minimumCash + $ringFence
    [decimal]$minorityEquity = $filed.Minority
    [decimal]$bookCommon = $coreWC + $launchWC + $ppe + $intangible + $affiliateAsset + $filed.Goodwill + $otherOperating - $pension + $opCash - $openingDebt - $minorityEquity
    [decimal]$openingBookCommon = $bookCommon
    [decimal]$openingCoreWC = $coreWC
    [decimal]$openingLaunchWC = $launchWC
    [decimal]$factor = 1
    [decimal]$pvPeriod = 0
    [decimal]$priorSales = $fiscalRevenue
    $preFade = $null
    $last = $null

    for ($i = 0; $i -lt 10; $i++) {
        $p = $i + 1
        $salesByRegion = [decimal[]]::new(3)
        $materialByRegion = [decimal[]]::new(3)
        $variableByRegion = [decimal[]]::new(3)
        $fixedByRegion = [decimal[]]::new(3)
        $adminByRegion = [decimal[]]::new(3)
        $profitByRegion = [decimal[]]::new(3)
        $unitsByRegion = [decimal[]]::new(3)
        $marketByRegion = [decimal[]]::new(3)
        $shareByRegion = [decimal[]]::new(3)
        $priceByRegion = [decimal[]]::new(3)
        [decimal]$grossSales = 0
        [decimal]$operatingSegmentEbitda = 0
        [decimal]$depreciation = 0
        [decimal]$shock = 1 - (1 - $industryCycle[$i]) * $stressDepth / [decimal]0.20

        for ($j = 0; $j -lt 3; $j++) {
            $base = $history[$j]
            [decimal]$p1Units = Mix ($fy27Sales[$j] / $fy27Prices[$j]) ($fy28OpeningAnnualized[$j] / $fy28OpeningPrices[$j]) $fromFiscalEndToP1
            [decimal]$p1Sales = Mix $fy27Sales[$j] $fy28OpeningAnnualized[$j] $fromFiscalEndToP1
            [decimal]$p1Price = $p1Sales / $p1Units
            [decimal]$p1Share = $p1Units / $market[$j][0]
            [decimal[]]$materialP1 = -0.0010, -0.0005, 0.0020
            [decimal[]]$adminP1 = 0.0277, 0.0390, 0.0375
            [decimal[]]$fixedResetP1 = 0.98, 0.94, 1.02
            if ($i -lt 5) {
                $w = $firstTransition[$i]
                $share = Mix $p1Share ($Case.Share5[$j] * $shareScale) $w
                $price = Mix $p1Price ($Case.Price5[$j] * $priceScale) $w
                $costPrice = Mix $p1Price $Case.Price5[$j] $w
                $materialDelta = Mix $materialP1[$j] $Case.Material5[$j] $w
                $fixedReset = Mix $fixedResetP1[$j] $Case.LaborReset5[$j] $w
                $adminRate = Mix $adminP1[$j] $Case.Admin5[$j] $w
            } else {
                $w = $Case.SharePath[$i-5]
                $share = (Mix $Case.Share5[$j] $Case.Share10[$j] $w) * $shareScale
                $price = (Mix $Case.Price5[$j] $Case.Price10[$j] $latePriceTransition[$i-5]) * $priceScale
                $costPrice = Mix $Case.Price5[$j] $Case.Price10[$j] $latePriceTransition[$i-5]
                $materialDelta = Mix $Case.Material5[$j] $Case.Material10[$j] $latePriceTransition[$i-5]
                $fixedReset = Mix $Case.LaborReset5[$j] $Case.LaborReset10[$j] $w
                $adminRate = Mix $Case.Admin5[$j] $Case.Admin10[$j] $w
            }
            [decimal]$builds = $market[$j][$i] * $shock
            [decimal]$effectiveShare = $share * $platformMixCycle[$i]
            [decimal]$units = $builds * $effectiveShare
            [decimal]$sales = $units * $price
            [decimal]$cycleCost = (1 - $shock) * [decimal]0.010
            [decimal]$costBasis = $units * $costPrice
            [decimal]$materials = $costBasis * ($base.Materials / $base.Sales + $materialDelta + $cycleCost + $materialRetentionDelta * $costReviewRamp[$i])
            [decimal]$variableLabor = $costBasis * ($base.Labor * (1 - $base.FixedLabor) / $base.Sales + $cycleCost / 2)
            [decimal]$fixedLabor = $base.Labor * $base.FixedLabor * $fixedIndex[$i] * $fixedReset
            [decimal]$admin = $sales * $adminRate
            $salesByRegion[$j] = $sales
            $materialByRegion[$j] = $materials
            $variableByRegion[$j] = $variableLabor
            $fixedByRegion[$j] = $fixedLabor
            $adminByRegion[$j] = $admin
            $unitsByRegion[$j] = $units
            $marketByRegion[$j] = $builds
            $shareByRegion[$j] = $effectiveShare
            $priceByRegion[$j] = $price
            $profitByRegion[$j] = $sales - $materials - $variableLabor - $fixedLabor - $admin
            $grossSales += $sales
            $operatingSegmentEbitda += $profitByRegion[$j]
            [decimal]$depnRate = $base.Dep / $base.Sales + $depnDelta * $costReviewRamp[$i]
            $depreciation += $depnRate * (($sales + $sales / $shock) / 2)
        }

        [decimal]$sales = $grossSales * (1 - $eliminationFraction)
        [decimal]$affiliateIncome = $Case.Affiliate[$i] * $affiliateIncomeScale
        [decimal]$affiliatePayout = $sharedAffiliatePayout[$i] + $affiliatePayoutDelta
        [decimal]$affiliateDividends = $affiliateIncome * $affiliatePayout
        [decimal]$affiliateSpend = $affiliateIncome - $affiliateDividends + [decimal]4
        [decimal]$corporate = (90 + $corporateReset * $costReviewRamp[$i]) * $fixedIndex[$i] + [decimal]0.002 * [math]::Max([decimal]0, $sales - 15168)
        [decimal]$sbc = $sales * [decimal]0.0023
        [decimal]$amortization = [math]::Min($intangible, $acquiredAmortization[$i])
        [decimal]$restructuring = $Case.Restruct[$i] * $restructuringScale
        [decimal]$adjustedEbitda = $operatingSegmentEbitda - $corporate + $affiliateIncome
        [decimal]$capex = $sales * ($Case.Capex[$i] + $capexDelta * $costReviewRamp[$i])
        [decimal]$targetCoreWC = $sales * ($Case.CoreWC[$i] + $coreWCDelta * $costReviewRamp[$i])
        [decimal]$targetLaunch = $sales * ($Case.Launch[$i] + $launchDelta * $costReviewRamp[$i])
        [decimal]$targetCash = $ringFence + $minimumCash * $sales / $fiscalRevenue
        [decimal]$ebit = $operatingSegmentEbitda - $corporate - $sbc - $depreciation - $amortization - $restructuring
        if ($HoldRatios -and $p -gt 5) {
            $ebit = $sales * $preFade.EBIT / $preFade.Sales
            $capex = $sales * $preFade.Capex / $preFade.Sales
            $amortization = [math]::Min($intangible, $sales * $preFade.Amortization / $preFade.Sales)
            $depreciation = $sales * $preFade.DA / $preFade.Sales - $amortization
            $targetCoreWC = $sales * $preFade.CoreWC / $preFade.Sales
            $targetLaunch = $sales * $preFade.Launch / $preFade.Sales
        }
        [decimal]$da = $depreciation + $amortization
        [decimal]$interestRate = $Case.Interest[$i] + $refinanceSpreadDelta * $costReviewRamp[$i]
        [decimal]$interest = $openingDebt * $interestRate
        [decimal]$shield = $sharedTaxShield[$i]
        [decimal]$tax = Get-Tax $sales $ebit $interest $shield
        [decimal]$minorityIncome = ($salesByRegion[0] + $salesByRegion[2]) * $minorityRate * $platformMixCycle[$i]
        [decimal]$minorityDividends = $minorityIncome * $nciPayout
        [decimal]$pretax = $ebit + $affiliateIncome - $interest
        [decimal]$netIncome = $pretax - $tax - $minorityIncome
        [decimal]$pensionFunding = [math]::Min($pension, [decimal]12)
        [decimal]$wcInvestment = $targetCoreWC + $targetLaunch - $coreWC - $launchWC
        [decimal]$other = $affiliateSpend + $pensionFunding + ($targetCash - $opCash) - ($minorityIncome - $minorityDividends)
        [decimal]$netInvestment = $capex - $da + $wcInvestment + $other
        [decimal]$netBorrowing = $debtShare * $netInvestment
        if ($NoBorrow) { $netBorrowing = 0 }
        [decimal]$ownerCash = $netIncome - $netInvestment + $netBorrowing
        $factor *= 1 + $DiscountRate
        $pvPeriod += $ownerCash / $factor

        $openingForRow = $openingDebt
        $openingDebt += $netBorrowing
        $coreWC = $targetCoreWC
        $launchWC = $targetLaunch
        $opCash = $targetCash
        $intangible -= $amortization
        $ppe += $capex - $depreciation
        $affiliateAsset += $affiliateSpend
        $pension -= $pensionFunding
        $minorityEquity += $minorityIncome - $minorityDividends
        $bookCommon += $netIncome - $ownerCash
        [decimal]$assetsNet = $ppe + $intangible + $affiliateAsset + $filed.Goodwill + $otherOperating + $opCash + $coreWC + $launchWC - $pension
        [decimal]$funding = $openingDebt + $minorityEquity + $bookCommon
        [decimal]$balanceError = $assetsNet - $funding
        if ([math]::Abs($balanceError) -gt [decimal]0.00000001) { throw "Balance mismatch $($Case.ID) P$p = $balanceError" }

        $row = [pscustomobject][ordered]@{
            ID = $Case.ID; P = $p; End = $valuationDate.AddYears($p).ToString('yyyy-MM-dd'); Sales = $sales;
            Growth = $sales / $priorSales - 1; AM = $salesByRegion[0]; EU = $salesByRegion[1]; AS = $salesByRegion[2]; Elim = $sales - $grossSales;
            BuildsAM = $marketByRegion[0]; BuildsEU = $marketByRegion[1]; BuildsAS = $marketByRegion[2];
            ShareAM = $shareByRegion[0]; ShareEU = $shareByRegion[1]; ShareAS = $shareByRegion[2];
            ContentAM = $priceByRegion[0]; ContentEU = $priceByRegion[1]; ContentAS = $priceByRegion[2];
            UnitsAM = $unitsByRegion[0]; UnitsEU = $unitsByRegion[1]; UnitsAS = $unitsByRegion[2];
            MaterialsAM = $materialByRegion[0]; MaterialsEU = $materialByRegion[1]; MaterialsAS = $materialByRegion[2];
            VariableAM = $variableByRegion[0]; VariableEU = $variableByRegion[1]; VariableAS = $variableByRegion[2];
            FixedAM = $fixedByRegion[0]; FixedEU = $fixedByRegion[1]; FixedAS = $fixedByRegion[2];
            AdminAM = $adminByRegion[0]; AdminEU = $adminByRegion[1]; AdminAS = $adminByRegion[2];
            CashOpAM = $profitByRegion[0]; CashOpEU = $profitByRegion[1]; CashOpAS = $profitByRegion[2];
            Corporate = $corporate; AdjustedEBITDA = $adjustedEbitda; SBC = $sbc; Restruct = $restructuring; EBIT = $ebit;
            Margin = $ebit / $sales; AffiliateIncome = $affiliateIncome; AffiliateDividends = $affiliateDividends;
            OpeningDebt = $openingForRow; Interest = $interest; RateDebt = $interestRate; Pretax = $pretax; Tax = $tax;
            NCI = $minorityIncome; CommonNI = $netIncome; DA = $da; Depreciation = $depreciation; Amortization = $amortization;
            Capex = $capex; WCInvestment = $wcInvestment; OtherInvestment = $other; NetInvestment = $netInvestment;
            NetBorrowing = $netBorrowing; OwnerCash = $ownerCash; PV = $ownerCash / $factor;
            OpCash = $opCash; CoreWC = $coreWC; Launch = $launchWC; PPandE = $ppe; Intangibles = $intangible;
            Goodwill = $filed.Goodwill; AffiliateAsset = $affiliateAsset; OtherOp = $otherOperating; Pension = $pension;
            NetOperatingAssets = $assetsNet; Debt = $openingDebt; MinorityEquity = $minorityEquity; CommonEquity = $bookCommon;
            BalanceError = $balanceError
        }
        if ($p -eq 5) { $preFade = $row }
        $project.Add($row)
        $last = $row
        $priorSales = $sales
    }

    # No moat has sufficient evidence of persistence beyond year 10. R follows r in every sensitivity.
    [decimal]$incrementalReturn = $DiscountRate
    [decimal]$terminalSales = $last.Sales * (1 + $growth)
    [decimal]$terminalEbit = $last.EBIT * (1 + $growth)
    [decimal]$terminalAffiliate = $last.AffiliateIncome * (1 + $growth)
    [decimal]$terminalInterest = $last.Debt * $last.RateDebt
    [decimal]$terminalMinority = $last.NCI * (1 + $growth)
    [decimal]$terminalTax = Get-Tax $terminalSales $terminalEbit $terminalInterest 0
    [decimal]$terminalNopat = $terminalEbit + $terminalAffiliate - (Get-Tax $terminalSales $terminalEbit 0 0)
    [decimal]$terminalNI = $terminalEbit + $terminalAffiliate - $terminalInterest - $terminalTax - $terminalMinority
    [decimal]$terminalNetInvestment = $growth / $incrementalReturn * $terminalNopat
    [decimal]$terminalBorrow = $debtShare * $terminalNetInvestment
    if ($NoBorrow) { $terminalBorrow = 0 }
    [decimal]$terminalOwnerCash = $terminalNI - $terminalNetInvestment + $terminalBorrow
    [decimal]$terminalValue = $terminalOwnerCash / ($DiscountRate - $growth)
    [decimal]$terminalPV = $terminalValue / $factor
    [decimal]$equity = $pvPeriod + $terminalPV + $excess

    return [pscustomobject][ordered]@{
        ID = $Case.ID; Name = $Case.Name; Probability = $Case.Probability; R = $incrementalReturn;
        ReinvestPct = $growth / $incrementalReturn; P5 = $preFade.Sales; P10 = $last.Sales;
        P5Gap = $preFade.Sales / $Case.P5Target - 1; P10Gap = $last.Sales / $Case.P10Target - 1;
        PreFadeMargin = $preFade.Margin; P10Margin = $last.Margin; P10Growth = $last.Growth;
        TerminalSales = $terminalSales; TerminalEBIT = $terminalEbit; TerminalAffiliate = $terminalAffiliate;
        TerminalInterest = $terminalInterest; TerminalTax = $terminalTax; TerminalNCI = $terminalMinority;
        TerminalNOPAT = $terminalNopat; TerminalNI = $terminalNI; TerminalInvestment = $terminalNetInvestment;
        TerminalBorrow = $terminalBorrow; TerminalOwnerCash = $terminalOwnerCash; TerminalValue = $terminalValue;
        PVYears = $pvPeriod; PVTerminal = $terminalPV; ExcessAssets = $excess; RawEquity = $equity;
        RawPerShare = $equity / $shares; Value = [math]::Max([decimal]0, $equity / $shares);
        OpeningCoreWC = $openingCoreWC; OpeningLaunch = $openingLaunchWC; OpeningBookCommon = $openingBookCommon;
        Years = $project.ToArray()
    }
}

[decimal]$estateAssets = $distressCash + $filed.Receivables * $distressReceivablesRecovery + $filed.Inventory * $distressInventoryRecovery + $filed.PPandE * $distressPPandERecovery + $filed.Affiliates * $distressAffiliateRecovery + ($filed.OtherCurrent + $filed.OtherNoncurrent) * $distressOtherAssetsRecovery
[decimal]$estateClaims = $openingFaceDebt + $filed.Payables * $distressAllowedTradeClaims + $estateExpense
[decimal]$rawDistress = $estateAssets - $estateClaims
[decimal]$distressValue = [math]::Max([decimal]0, $rawDistress / $shares)
[decimal]$weighted = $defaultProbability * $distressValue
[decimal]$probabilities = $defaultProbability
$results = foreach ($case in $cases) {
    $caseResult = Invoke-Case $case $rate $false $false
    $weighted += $case.Probability * $caseResult.Value
    $probabilities += $case.Probability
    $caseResult
}
if ($probabilities -ne 1) { throw "Scenario probabilities sum to $probabilities." }

if ($SummaryOnly) { return $weighted }

$sensitivities = foreach ($case in $cases) {
    [pscustomobject]@{
        ID = $case.ID
        Minus100bp = (Invoke-Case $case ($rate - [decimal]0.01) $false $false).Value
        Plus100bp = (Invoke-Case $case ($rate + [decimal]0.01) $false $false).Value
        NoNewBorrow = (Invoke-Case $case $rate $true $false).Value
        HoldPreFadeRatios = (Invoke-Case $case $rate $false $true).Value
    }
}
$sensitivities += [pscustomobject]@{ ID = 'D'; Minus100bp = $distressValue; Plus100bp = $distressValue; NoNewBorrow = $distressValue; HoldPreFadeRatios = $distressValue }

[pscustomobject]@{ Rate = $rate; Treasury = $treasury; ERP = $erp; Growth = $growth; Shares = $shares; DebtShare = $debtShare; OpeningIC = $investedCapital; OpeningDebt = $openingFaceDebt; OperatingCash = $minimumCash; RingFence = $ringFence; Cash = $valuationCash; ExcessAssets = $excess; OldROIC = $oldRoic; Fiscal27Sales = $fiscalRevenue; NextAnnualizedSales = $fy28OpeningRevenue; DaysRemainingFY27 = ($fiscalYearEnd - $valuationDate).Days; WeightedValue = $weighted } | Format-List
$results | Select-Object ID,Probability,P5,P10,P10Margin,P10Growth,PVYears,PVTerminal,RawPerShare,Value | Format-Table -AutoSize
$sensitivities | Format-Table -AutoSize
[pscustomobject]@{ ID = 'D'; Probability = $defaultProbability; EstateAssets = $estateAssets; SeniorAndTradeClaims = $estateClaims; EstateDeficit = $rawDistress; Recovery = $distressValue } | Format-List

if ($Export) {
    $outputFolder = $PSScriptRoot
    $results | Select-Object * -ExcludeProperty Years | Export-Csv -NoTypeInformation -Path (Join-Path $outputFolder '02-model-values.csv')
    $sensitivities | Export-Csv -NoTypeInformation -Path (Join-Path $outputFolder '02-model-sensitivities.csv')
    $results | ForEach-Object { $_.Years } | Export-Csv -NoTypeInformation -Path (Join-Path $outputFolder '02-model-schedules.csv')
}
