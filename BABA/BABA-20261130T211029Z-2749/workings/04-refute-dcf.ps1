param([switch] $Schedules)
$ErrorActionPreference = 'Stop'
# Original inputs transcribed from Model for the independent reconstruction below.

# Market inputs. Treasury November 30 and Damodaran November 1, 2026.
$valuationDate = [datetime] '2026-11-30'
$treasuryYield = 0.0493d
$equityRiskPremium = 0.0441d
$usdPerEur = 1.0894d
$cnyPerEur = 7.2472d
$sharesBillions = 2.437221962875d # Research employee-diluted basis with convertibles as debt.

# September 30, 2026 Form 6-K exhibit 99.1, native RMB millions.
$september = @{
    RevenueTtm = 1068695
    Treasury = 487929
    Cash = 192143
    ShortInvestments = 168017
    OtherInvestmentsCurrent = 67081
    OtherInvestmentsLong = 403249
    EquityMethod = 192558
    Restricted = 40635
    TradeAssets = 350307
    TradeLiabilities = 412610
    MerchantDeposits = 231
    CustomerAdvances = 90805
    TaxPayable = 17738
    NetPpe = 338907
    Intangibles = 15873
    Goodwill = 242415
    OtherLongAssets = 125900
    DeferredRevenue = 11033
    DeferredTax = 69242
    OtherLongLiabilities = 29502
    Debt = @(23250, 66241, 114577, 54298, 8843)
    Mezzanine = 7643
    Noncontrolling = 56101
    TotalEquity = 1231072
    TotalLiabilities = 898370
}
# FY2026 Note 19 and Note 7. Use March invoice finance as the interim proxy.
$invoiceFinanceRmb = 10934
$marchInvestmentDtrRmb = 33386
$marchTotalDtrRmb = 46060
$operatingCashRatio = 0.035d
$accessibleTreasuryFraction = 0.75d
$nonTreasuryRecoveryFraction = 0.75d
$equityMethodRecoveryFraction = 0.75d
$baseNciRevenueRate = 0.0025d
$intangAmortizationRate = 0.0024d
$newAssetDepreciationRate = 0.06d
$bridgeGrossMargin = 0.382d
$bridgeSalesRatio = 0.163d
$bridgeRdRatio = 0.084d
$bridgeGaRatio = 0.035d
$bridgeTaxRate = 0.25d
$bridgeInterestRate = 0.0425d
$bridgeTradeNwcUseRmb = 3000
$bridgeOtherReinvestmentRmb = 700
$bridgeDisclosedNetFinancingRmb = 0
$unusedAncillaryLineUsd = 2.60d
$unusedSecondRevolverUsd = 3.33d
$latestHalfNetBankBorrowingRmb = 14802
$weakCreditMinCoverage = 1.5d
$statutoryOperatingTaxRate = 0.25d

# Revenue columns: China merchant fees, China direct, quick, international retail,
# global wholesale, cloud/T-Head, AI Labs, other plus unallocated.
$lastQuarterRmb = @(75033, 23464, 58757, 25723, 14260, 60973, 4435, 28256)
$lastQuarterConsolidatedRmb = 271519
$firstHalfRmb = @(157580, 51817, 112052, 53484, 28166, 109410, 7773, 57842)
$firstHalfConsolidatedRmb = 540472
$priorDecemberMerchantRmb = 102664
$priorDecemberCloudRmb = 43284
$decemberQuarterRmb = @(105700, 29000, 62500, 28500, 16000, 71300, 5500, 28600)
$marchQuarterFactor = @(0.73d, 0.82d, 1.01d, 0.94d, 0.99d, 1.13d, 1.15d, 1.00d)
$decemberShare = @(0.27d, 0.31d, 0.33d, 0.32d, 0.32d, 0.3333333333333333333333333333d, 0.3333333333333333333333333333d, 0.3333333333333333333333333333d)
$decemberQuarterCapexRmb = 60000
$marchQuarterCapexRmb = 64000

# Anchors. Growth uses periods 2/4/6/10. Costs, margin, tax, depreciation and
# working capital use periods 1/3/6/10. Operating costs are sales, R&D and G&A.
# Capex ratios cover periods 2-6. After period 6 they fade to the terminal formula.
$scenarios = [ordered] @{
    W1 = @{
        Name = 'Dual Franchises'
        Probability = 0.4d
        TerminalGrowth = 0.035d
        MoatReturn = 0.145d
        FirstHalfGrowth = @(0.05d, 0.02d, 0.2d, 0.04d, 0.09d, 0.37d, 0.55d, 0.02d)
        OctoberNovemberGrowth = @(0.055d, 0.02d, 0.18d, 0.05d, 0.08d, 0.37d, 0.48d, 0.03d)
        AprNovCapexRmb = 182000
        RevenueGrowth = @(@(0.055d, 0.025d, 0.16d, 0.07d, 0.08d, 0.42d, 0.45d, 0.04d), @(0.055d, 0.025d, 0.12d, 0.08d, 0.07d, 0.26d, 0.32d, 0.05d), @(0.05d, 0.025d, 0.08d, 0.07d, 0.055d, 0.15d, 0.18d, 0.045d), @(0.032d, 0.025d, 0.038d, 0.035d, 0.035d, 0.045d, 0.045d, 0.03d))
        GrossMargin = @(@(0.65d, 0.15d, 0.1d, 0.23d, 0.59d, 0.3d, -0.1d, 0.25d), @(0.67d, 0.16d, 0.15d, 0.25d, 0.6d, 0.34d, 0.07d, 0.26d), @(0.69d, 0.17d, 0.19d, 0.27d, 0.61d, 0.38d, 0.22d, 0.27d), @(0.68d, 0.17d, 0.18d, 0.26d, 0.6d, 0.37d, 0.25d, 0.27d))
        OperatingCosts = @(@(0.152d, 0.085d, 0.034d), @(0.143d, 0.092d, 0.032d), @(0.126d, 0.088d, 0.029d), @(0.124d, 0.083d, 0.029d))
        CapexRatios = @(0.202d, 0.184d, 0.164d, 0.139d, 0.116d)
        AssetDepreciation = @(0.147d, 0.153d, 0.162d, 0.166d)
        WorkingCapital = @(-0.095d, -0.097d, -0.104d, -0.105d)
        OtherReinvestment = @(0.0035d, 0.0035d, 0.003d, 0.002d)
        Tax = @(0.246d, 0.244d, 0.245d, 0.25d)
        Interest = @(0.0425d, 0.045d, 0.045d, 0.045d)
        EarlyTaxSavingsRmb = @(2000, 1500, 1000)
    }
    W2 = @{
        Name = 'Commerce Anchor'
        Probability = 0.35d
        TerminalGrowth = 0.03d
        MoatReturn = 0.135d
        FirstHalfGrowth = @(0.045d, 0.025d, 0.17d, 0.03d, 0.08d, 0.3d, 0.35d, 0.015d)
        OctoberNovemberGrowth = @(0.05d, 0.025d, 0.15d, 0.045d, 0.07d, 0.3d, 0.28d, 0.025d)
        AprNovCapexRmb = 160000
        RevenueGrowth = @(@(0.05d, 0.025d, 0.13d, 0.05d, 0.07d, 0.23d, 0.25d, 0.035d), @(0.045d, 0.025d, 0.09d, 0.05d, 0.06d, 0.12d, 0.15d, 0.035d), @(0.04d, 0.023d, 0.065d, 0.045d, 0.045d, 0.075d, 0.09d, 0.03d), @(0.03d, 0.025d, 0.035d, 0.033d, 0.032d, 0.035d, 0.035d, 0.028d))
        GrossMargin = @(@(0.65d, 0.15d, 0.1d, 0.23d, 0.59d, 0.285d, -0.12d, 0.25d), @(0.67d, 0.16d, 0.14d, 0.24d, 0.6d, 0.285d, -0.02d, 0.25d), @(0.68d, 0.17d, 0.17d, 0.25d, 0.6d, 0.28d, 0.07d, 0.26d), @(0.67d, 0.17d, 0.16d, 0.25d, 0.59d, 0.275d, 0.11d, 0.26d))
        OperatingCosts = @(@(0.153d, 0.084d, 0.034d), @(0.145d, 0.086d, 0.032d), @(0.134d, 0.076d, 0.029d), @(0.13d, 0.074d, 0.029d))
        CapexRatios = @(0.155d, 0.133d, 0.109d, 0.095d, 0.083d)
        AssetDepreciation = @(0.147d, 0.154d, 0.16d, 0.163d)
        WorkingCapital = @(-0.092d, -0.09d, -0.091d, -0.093d)
        OtherReinvestment = @(0.003d, 0.003d, 0.0025d, 0.0018d)
        Tax = @(0.249d, 0.247d, 0.25d, 0.25d)
        Interest = @(0.0425d, 0.047d, 0.048d, 0.048d)
        EarlyTaxSavingsRmb = @(1800, 1200, 600)
    }
    W3 = @{
        Name = 'Cloud Pivot'
        Probability = 0.15d
        TerminalGrowth = 0.0325d
        MoatReturn = 0.13d
        FirstHalfGrowth = @(0.015d, 0, 0.125d, 0.018d, 0.07d, 0.39d, 0.6d, 0.005d)
        OctoberNovemberGrowth = @(-0.005d, -0.02d, 0.11d, 0.02d, 0.06d, 0.42d, 0.5d, 0.01d)
        AprNovCapexRmb = 185000
        RevenueGrowth = @(@(-0.035d, -0.03d, 0.085d, 0.025d, 0.055d, 0.455d, 0.48d, 0.02d), @(-0.035d, -0.025d, 0.056d, 0.036d, 0.055d, 0.275d, 0.34d, 0.025d), @(-0.015d, -0.005d, 0.045d, 0.047d, 0.045d, 0.16d, 0.2d, 0.028d), @(0.015d, 0.012d, 0.025d, 0.03d, 0.03d, 0.048d, 0.048d, 0.025d))
        GrossMargin = @(@(0.638d, 0.145d, 0.085d, 0.225d, 0.585d, 0.308d, -0.1d, 0.246d), @(0.594d, 0.135d, 0.1d, 0.23d, 0.58d, 0.35d, 0.08d, 0.25d), @(0.56d, 0.135d, 0.13d, 0.25d, 0.58d, 0.392d, 0.22d, 0.245d), @(0.555d, 0.14d, 0.125d, 0.245d, 0.575d, 0.39d, 0.245d, 0.25d))
        OperatingCosts = @(@(0.156d, 0.087d, 0.036d), @(0.151d, 0.1d, 0.037d), @(0.135d, 0.092d, 0.033d), @(0.13d, 0.09d, 0.033d))
        CapexRatios = @(0.218d, 0.207d, 0.185d, 0.158d, 0.133d)
        AssetDepreciation = @(0.149d, 0.155d, 0.165d, 0.172d)
        WorkingCapital = @(-0.088d, -0.079d, -0.074d, -0.075d)
        OtherReinvestment = @(0.004d, 0.0045d, 0.0035d, 0.0025d)
        Tax = @(0.251d, 0.25d, 0.251d, 0.252d)
        Interest = @(0.0425d, 0.048d, 0.05d, 0.05d)
        EarlyTaxSavingsRmb = @(1200, 1000, 600)
    }
    W4 = @{
        Name = 'Competitive Squeeze'
        Probability = 0.08d
        TerminalGrowth = 0.02d
        MoatReturn = 0
        FirstHalfGrowth = @(-0.025d, -0.03d, 0.08d, -0.035d, 0.045d, 0.25d, 0.25d, -0.01d)
        OctoberNovemberGrowth = @(-0.045d, -0.04d, 0.04d, -0.04d, 0.035d, 0.22d, 0.18d, 0)
        AprNovCapexRmb = 145000
        RevenueGrowth = @(@(-0.06d, -0.045d, 0.04d, -0.035d, 0.025d, 0.12d, 0.15d, -0.01d), @(-0.05d, -0.03d, 0.025d, -0.015d, 0.025d, 0.078d, 0.08d, 0.005d), @(-0.025d, -0.015d, 0.02d, 0.005d, 0.025d, 0.052d, 0.055d, 0.009d), @(0.01d, 0.01d, 0.02d, 0.02d, 0.022d, 0.028d, 0.027d, 0.015d))
        GrossMargin = @(@(0.63d, 0.14d, 0.075d, 0.211d, 0.58d, 0.275d, -0.15d, 0.24d), @(0.58d, 0.13d, 0.08d, 0.205d, 0.553d, 0.263d, -0.09d, 0.23d), @(0.558d, 0.128d, 0.095d, 0.215d, 0.548d, 0.256d, 0.03d, 0.23d), @(0.55d, 0.13d, 0.11d, 0.218d, 0.55d, 0.26d, 0.08d, 0.236d))
        OperatingCosts = @(@(0.16d, 0.087d, 0.037d), @(0.157d, 0.085d, 0.036d), @(0.147d, 0.071d, 0.032d), @(0.141d, 0.064d, 0.032d))
        CapexRatios = @(0.125d, 0.106d, 0.085d, 0.072d, 0.064d)
        AssetDepreciation = @(0.148d, 0.155d, 0.16d, 0.16d)
        WorkingCapital = @(-0.078d, -0.064d, -0.052d, -0.048d)
        OtherReinvestment = @(0.003d, 0.0025d, 0.0018d, 0.0015d)
        Tax = @(0.26d, 0.27d, 0.27d, 0.265d)
        Interest = @(0.0425d, 0.052d, 0.057d, 0.057d)
        EarlyTaxSavingsRmb = @(400, 0, 0)
    }
}
$distressProbability = 0.02d
$distressRecovery = @{
    Treasury = 0.65d; Securities = 0.40d; EquityMethod = 0.25d; Restricted = 1d
    TradeAssets = 0.35d; NetPpe = 0.35d; OtherLongAssets = 0.20d
    IntangiblesAndGoodwill = 0.05d; Administration = 0.02d
}
# Prior invested capital snapshots, RMB millions. Columns: gross debt,
# invoice finance, equity plus mezzanine, cash and investments incl. treasury,
# nonoperating investment deferred tax and gross annual revenue.
$historicalCapital = @(
    @(170776, 0, 1112599, 995102, 30666, 941168),
    @(230703, 4470, 1090106, 995080, 34773, 996347),
    @(259996, 10934, 1126270, 973639, 33386, 1023670)
)
# GAAP operating income, GAAP tax, pretax income and cash income tax. FY24, 25, 26.
$historicalTax = @(
    @(113350, 22529, 101596, 32486),
    @(140905, 35445, 155455, 33409),
    @(50150, 30045, 129387, 34013)
)
$awsOperatingIncome = 45.606d
$awsSegmentAssets = @(155.953d, 252.588d)

# Audited source inputs. Amounts are millions in the filings' RMB unless labeled USD.
# For each baseline row: FY2026, September 2025 half-year, September 2026 half-year.
$filedFlow = [ordered] @{
    Sales = @(1023670, 495447, 540472)
    EBIT = @(50150, 40353, 44277)
    NetIncome = @(102127, 62994, 74864)
    CommonIncome = @(105904, 64106, 75072)
    DepreciationProxy = @((37067 + 5079 - 1729), (15074 + 1633), (25233 + 1321))
    Capex = @(126063, 70177, 118155)
    SBC = @(14821, 6870, 6731)
    OperatingCashFlow = @(76213, 30771, 38635)
    NetInvestmentInflow = @(29045, 29710, 7303)
}
$grantOrdinary = 3947118d # November 23 Form 6-K Exhibit 99.1.
$ztoSharesSold = @(17723921d, 1489042d, 5787037d) # November 25 Schedule 13D/A, Item 5(c).
$ztoUsdPaidPerAds = 19.28d
$ztoPreviouslyMarkedUsd = 482d # Sale proceeds proxy for prior securities carrying value, refined if disclosed.
$usdMillionsToBillions = 1000d
$modelPublishedPerAds = @{
    W1 = @(176.96d, 213.83d, 151.14d, 155.27d, 180.62d)
    W2 = @(112.17d, 128.95d, 100.04d, 101.17d, 115.64d)
    W3 = @(93.18d, 112.47d, 79.66d, 78.84d, 84.66d)
    W4 = @(37.17d, 38.73d, 35.98d, 35.32d, 33.85d)
}

function Sum-Decimal([decimal[]] $numbers) {
    $sum = 0d
    foreach ($number in $numbers) { $sum += $number }
    return $sum
}

function Maximum([decimal] $first, [decimal] $second) {
    if ($first -gt $second) { return $first }
    return $second
}

function Assert-Near([decimal] $actual, [decimal] $expected, [string] $test) {
    $difference = $actual - $expected
    if ($difference -gt 0.000001d -or $difference -lt -0.000001d) {
        throw "$test failed. Actual $actual, expected $expected."
    }
}

function Interpolate-Input([int] $period, [int[]] $periods, [array] $vectors) {
    if ($period -eq $periods[0]) { return $vectors[0] }
    $end = 1
    while ($period -gt $periods[$end]) { $end++ }
    $start = $end - 1
    $remaining = $periods[$end] - $period
    $span = $periods[$end] - $periods[$start]
    for ($item = 0; $item -lt @($vectors[$end]).Count; $item++) {
        ($remaining * @($vectors[$start])[$item] + ($span - $remaining) * @($vectors[$end])[$item]) / [decimal] $span
    }
}

function Convert-ToUsdBillion([decimal] $rmbMillions) {
    $rmbMillions / $fx / $usdMillionsToBillions
}

function Get-DiscountFactors([decimal] $rate) {
    $factor = 1d
    for ($year = 1; $year -le 10; $year++) {
        $factor /= 1d + $rate
        $factor
    }
}

function Get-ExcessAssets([bool] $soldZto) {
    $cashPool = $unrestrictedOpening - $cashMinimum
    $securities = $reportedSecurities
    if ($soldZto) {
        $cashPool += $ztoProceedsRmb
        $securities -= $ztoPreviouslyMarkedUsd * $fx
    }
    (Convert-ToUsdBillion ($cashPool * $accessibleTreasuryFraction + $securities * $nonTreasuryRecoveryFraction +
        $september.EquityMethod * $equityMethodRecoveryFraction - $portfolioTax - $september.Mezzanine))
}

function Get-Recovery([decimal] $shares, [bool] $soldZto) {
    $treasuryInWaterfall = $unrestrictedOpening
    $securitiesInWaterfall = $reportedSecurities
    if ($soldZto) {
        $treasuryInWaterfall += $ztoProceedsRmb
        $securitiesInWaterfall -= $ztoPreviouslyMarkedUsd * $fx
    }
    $realizations = $treasuryInWaterfall * $distressRecovery.Treasury +
        $securitiesInWaterfall * $distressRecovery.Securities + $september.EquityMethod * $distressRecovery.EquityMethod +
        $september.Restricted * $distressRecovery.Restricted + $september.TradeAssets * $distressRecovery.TradeAssets +
        $startingPpe * $distressRecovery.NetPpe + $september.OtherLongAssets * $distressRecovery.OtherLongAssets +
        ($september.Goodwill + $september.Intangibles) * $distressRecovery.IntangiblesAndGoodwill
    $cost = $realizations * $distressRecovery.Administration
    $claims = $september.TotalLiabilities + $september.Mezzanine + $september.Noncontrolling
    $raw = (Convert-ToUsdBillion ($realizations - $cost - $claims)) / $shares
    [pscustomobject] @{
        Value = Maximum 0d $raw; Raw = $raw; Assets = Convert-ToUsdBillion $realizations
        Costs = Convert-ToUsdBillion $cost; Claims = Convert-ToUsdBillion $claims
    }
}

function Get-RebuiltValue([string] $id, [decimal] $rate, [string] $run, [decimal] $shares, [decimal] $addOn) {
    $inputs = $scenarios[$id]
    $probability = $inputs.Probability
    $g = $inputs.TerminalGrowth
    $Rnew = $inputs.MoatReturn
    if ($Rnew -eq 0d) { $Rnew = $rate }
    $lendingShare = $capitalShare
    if ($run -eq 'NoBorrow') { $lendingShare = 0d }
    $factors = @(Get-DiscountFactors $rate)
    $segmentSales = for ($business = 0; $business -lt 8; $business++) {
        $dec = $decemberQuarterRmb[$business] * $decemberShare[$business]
        $octNov = $decemberQuarterRmb[$business] - $dec
        $mar = $decemberQuarterRmb[$business] * $marchQuarterFactor[$business]
        $h1 = $firstHalfRmb[$business] * (1d + $inputs.FirstHalfGrowth[$business])
        $dec + $mar + $h1 + $octNov * (1d + $inputs.OctoberNovemberGrowth[$business])
    }
    $openingWc = $startingWc
    $ppe = $startingPpe
    $otherAssets = $startingOther
    $bt = $borrowedCapital
    $eq = $startingCommonEquity
    $precedingRevenue = $openingRevenue
    $pv1to10 = 0d
    $years = for ($year = 1; $year -le 10; $year++) {
        if ($year -ge 2) {
            $rates = @(Interpolate-Input $year @(2, 4, 6, 10) $inputs.RevenueGrowth)
            for ($i = 0; $i -lt 8; $i++) { $segmentSales[$i] += $segmentSales[$i] * $rates[$i] }
        }
        $sales = (Sum-Decimal $segmentSales) * $netShare
        $gm = @(Interpolate-Input $year $costYears $inputs.GrossMargin)
        $gross = 0d
        for ($i = 0; $i -lt 8; $i++) { $gross += $segmentSales[$i] * $gm[$i] }
        $gross *= $netShare
        $functionCosts = @(Interpolate-Input $year $costYears $inputs.OperatingCosts)
        $amort = $sales * $intangAmortizationRate
        $income = $gross - $sales * (Sum-Decimal $functionCosts) - $amort
        $wcRatioNow = Interpolate-Input $year $costYears $inputs.WorkingCapital
        if ($year -gt 6 -and $run -eq 'HoldRatios') {
            $wcRatioNow = $ratiosAt6.Wc
            $income = $sales * $ratiosAt6.Margin
        }
        $wc = $sales * $wcRatioNow
        $growthCapital = $wc - $openingWc
        $other = $sales * (Interpolate-Input $year $costYears $inputs.OtherReinvestment)
        $taxRateNow = Interpolate-Input $year $costYears $inputs.Tax
        $intRateNow = Interpolate-Input $year $costYears $inputs.Interest
        $interest = $bt * $intRateNow
        $taxCredit = 0d
        if ($year -le 3) { $taxCredit = $inputs.EarlyTaxSavingsRmb[$year - 1] }
        $netIncome = $income - $interest - (Maximum 0d (($income - $interest) * $taxRateNow - $taxCredit)) -
            $sales * $baseNciRevenueRate
        $nopat = $income - (Maximum 0d ($income * $taxRateNow - $taxCredit))
        $baseDA = $ppe * (Interpolate-Input $year $costYears $inputs.AssetDepreciation) + $amort
        if ($year -eq 1) {
            $capex = $decemberQuarterCapexRmb / 3d + $marchQuarterCapexRmb + $inputs.AprNovCapexRmb
        } elseif ($year -le 6) {
            $capex = $inputs.CapexRatios[$year - 2] * $sales
        } else {
            $transitionWeight = ($year - 6) / 4d
            $targetNet = $nopat * $g / $Rnew
            $replacementAndGrowth = ($targetNet + $baseDA - $growthCapital - $other) / (1d - $newAssetDepreciationRate)
            $capex = $sales * $ratiosAt6.Capex * (1d - $transitionWeight) + $replacementAndGrowth * $transitionWeight
        }
        $da = $baseDA + $capex * $newAssetDepreciationRate
        if ($year -gt 6 -and $run -eq 'HoldRatios') {
            $da = $ratiosAt6.Da * $sales
            $capex = $ratiosAt6.Capex * $sales
        }
        if ($year -eq 6) {
            $ratiosAt6 = @{ Wc = $wcRatioNow; Margin = $income / $sales; Capex = $capex / $sales; Da = $da / $sales }
        }
        $invest = $capex + $growthCapital + $other - $da
        $draw = $lendingShare * $invest
        if ($draw -gt 0d) {
            $limit = $facilityLimit
            if ($id -eq 'W3' -and $year -le 6) { $limit = 2d * $latestHalfNetBankBorrowingRmb }
            if ($id -eq 'W4') {
                $limit = $latestHalfNetBankBorrowingRmb
                if ($income -lt $weakCreditMinCoverage * $interest) { $limit = 0d }
            }
            if ($draw -gt $limit) { $draw = $limit }
        }
        $fcfe = $netIncome - $invest + $draw
        $pv1to10 += $fcfe * $factors[$year - 1]
        $ppe += $capex - $da + $amort
        $otherAssets += $other - $amort
        $endCapital = $wc + $ppe + $otherAssets
        $eq += $invest - $draw
        $bt += $draw
        Assert-Near $endCapital ($eq + $bt + $september.Noncontrolling) "$id $run year $year balance"
        Assert-Near $fcfe ($netIncome + $da - $capex - $growthCapital - $other + $draw) "$id year $year owner cash"
        if ($year -eq 10 -and $run -ne 'HoldRatios') {
            Assert-Near $invest ($nopat * $g / $Rnew) "$id period-10 fade"
        }
        [pscustomobject] @{
            Year = $year; End = $valuationDate.AddYears($year).ToString('yyyy-MM-dd')
            Sales = Convert-ToUsdBillion $sales; EBIT = Convert-ToUsdBillion $income
            Gross = Convert-ToUsdBillion $gross; Common = Convert-ToUsdBillion $netIncome
            Growth = $sales / $precedingRevenue - 1d; Margin = $income / $sales
            Capex = Convert-ToUsdBillion $capex; DA = Convert-ToUsdBillion $da
            WcUse = Convert-ToUsdBillion $growthCapital; Other = Convert-ToUsdBillion $other
            DebtDraw = Convert-ToUsdBillion $draw; FCFE = Convert-ToUsdBillion $fcfe
            PV = Convert-ToUsdBillion ($fcfe * $factors[$year - 1]); Capital = Convert-ToUsdBillion $endCapital
            Debt = Convert-ToUsdBillion $bt; CommonEquity = Convert-ToUsdBillion $eq
        }
        $openingWc = $wc
        $precedingRevenue = $sales
    }
    $sales11 = $sales * (1d + $g)
    $ebit11 = $income * (1d + $g)
    $interest11 = $bt * $intRateNow
    $nopat11 = $ebit11 * (1d - $taxRateNow)
    $pretax11 = $ebit11 - $interest11
    $ni11 = $pretax11 - (Maximum 0d ($pretax11 * $taxRateNow)) - $sales11 * $baseNciRevenueRate
    $cap11 = $g / $Rnew * $nopat11
    Assert-Near ($cap11 / $nopat11) ($g / $Rnew) "$id period-11 reinvestment ratio"
    $fcfe11 = $ni11 - $cap11 * (1d - $lendingShare)
    $tv = $fcfe11 / ($rate - $g)
    $pvF = Convert-ToUsdBillion $pv1to10
    Assert-Near $pvF (Sum-Decimal @($years.PV)) "$id PV sum"
    $pvT = Convert-ToUsdBillion ($tv * $factors[-1])
    $raw = ($addOn + $pvF + $pvT) / $shares
    [pscustomobject] @{
        Id = $id; Probability = $probability; Value = Maximum 0d $raw; Raw = $raw; Years = $years
        PV10 = $pvF; PVT = $pvT; TaxRate = $taxRateNow; Return = $Rnew; Growth = $g
        Nopat11 = Convert-ToUsdBillion $nopat11; Investment11 = Convert-ToUsdBillion $cap11
        Owner11 = Convert-ToUsdBillion $fcfe11; Terminal10 = Convert-ToUsdBillion $tv
        ReinvestShare = $g / $Rnew
        Gross11 = Convert-ToUsdBillion ($gross * (1d + $g))
        DebtGrowthMismatch = Convert-ToUsdBillion ($lendingShare * $cap11 - $g * $bt)
    }
}

$fx = $cnyPerEur / $usdPerEur
$marketRate = $treasuryYield + $equityRiskPremium
$costYears = @(1, 3, 6, 10)
$netShare = [decimal] $firstHalfConsolidatedRmb / (Sum-Decimal $firstHalfRmb)
$facilityLimit = ($unusedAncillaryLineUsd + $unusedSecondRevolverUsd) * 1000d * $fx
$testFactors = @(Get-DiscountFactors 0.25d)
Assert-Near (100d * $testFactors[0]) 80d 'One cash flow at 25 percent'
Assert-Near (100d * $testFactors[1]) 64d 'Two cash flows at 25 percent'

$history = [ordered] @{}
foreach ($name in $filedFlow.Keys) {
    $values = $filedFlow[$name]
    $history[$name] = $values[0] - $values[1] + $values[2]
}
$history.WorkingCapitalProxy = (350307 - 412610 - 231 - 90805) - (232673 - 340769 - 251 - 71241)
$history.CFOlessCapex = $history.OperatingCashFlow - $history.Capex
$history.FY26BoughtIntangibles = 874d
$history.FY26GrossCashPaidForBusinessCombinations = 1503d
$history.FY26BusinessCombinationsNetOfCashAcquired = 1212d
$september.RevenueTtm = $history.Sales

$reportedSecurities = $september.OtherInvestmentsCurrent + $september.OtherInvestmentsLong -
    ($september.Treasury - $september.Cash - $september.ShortInvestments)
$portfolioTax = $marchInvestmentDtrRmb + $september.DeferredTax - $marchTotalDtrRmb
$borrowedCapital = (Sum-Decimal $september.Debt) - $invoiceFinanceRmb
$septWc = $september.RevenueTtm * $operatingCashRatio + $september.TradeAssets +
    $september.Restricted - ($september.TradeLiabilities + $september.MerchantDeposits + $september.CustomerAdvances +
        $september.TaxPayable + $invoiceFinanceRmb)
$septOther = $september.Intangibles + $september.Goodwill + $september.OtherLongAssets -
    ($september.DeferredRevenue + $september.DeferredTax + $september.OtherLongLiabilities) + $portfolioTax
$septIc = $septWc + $september.NetPpe + $septOther
Assert-Near $septIc ($borrowedCapital + $september.TotalEquity + $september.Mezzanine - $september.Treasury -
    $reportedSecurities - $september.EquityMethod + $portfolioTax + $september.RevenueTtm * $operatingCashRatio) 'September BS bridge'
$capitalShare = $borrowedCapital / $septIc
$octNovSales = 0d
for ($i = 0; $i -lt 8; $i++) { $octNovSales += $decemberQuarterRmb[$i] * (1d - $decemberShare[$i]) }
$octNovSales *= $netShare
$priorOctNovSales = $octNovSales - $netShare * (
    ($decemberQuarterRmb[0] - $priorDecemberMerchantRmb) * (1d - $decemberShare[0]) +
    ($decemberQuarterRmb[5] - $priorDecemberCloudRmb) * (1d - $decemberShare[5]))
$openingRevenue = $september.RevenueTtm + $octNovSales - $priorOctNovSales
$cashMinimum = $openingRevenue * $operatingCashRatio
$bridgeWc = $bridgeTradeNwcUseRmb + $cashMinimum - $september.RevenueTtm * $operatingCashRatio
$bridgeCap = $decemberQuarterCapexRmb * 2d / 3d
$bridgeDep = $september.NetPpe * 0.147d / 6d + $bridgeCap * 0.03d
$bridgeAmort = $octNovSales * $intangAmortizationRate
$bridgeOperating = $octNovSales * ($bridgeGrossMargin - $bridgeSalesRatio - $bridgeRdRatio - $bridgeGaRatio) - $bridgeAmort
$bridgeEbt = $bridgeOperating - $borrowedCapital * $bridgeInterestRate / 6d
$bridgeCommon = $bridgeEbt - (Maximum 0d ($bridgeEbt * $bridgeTaxRate)) - $octNovSales * $baseNciRevenueRate
$bridgeCash = $bridgeCommon + $bridgeDep + $bridgeAmort - $bridgeCap - $bridgeWc - $bridgeOtherReinvestmentRmb +
    $bridgeDisclosedNetFinancingRmb
$startingPpe = $september.NetPpe + $bridgeCap - $bridgeDep
$startingOther = $septOther + $bridgeOtherReinvestmentRmb - $bridgeAmort
$startingWc = $septWc + $bridgeWc
$startingCommonEquity = $septIc - $borrowedCapital - $september.Noncontrolling + $bridgeCommon - $bridgeCash
$borrowedCapital += $bridgeDisclosedNetFinancingRmb
Assert-Near ($startingPpe + $startingOther + $startingWc) ($startingCommonEquity + $borrowedCapital +
    $september.Noncontrolling) 'November BS bridge'
$unrestrictedOpening = $september.Treasury + $bridgeCash
$ztoProceedsRmb = (Sum-Decimal $ztoSharesSold) * $ztoUsdPaidPerAds / 1000000d * $fx

$addedAdsBillions = $grantOrdinary / 8d / 1000000000d
$updatedShares = $sharesBillions + $addedAdsBillions
$originalCapitalAddOn = Get-ExcessAssets $false
$updatedCapitalAddOn = Get-ExcessAssets $true
$originalDistress = Get-Recovery $sharesBillions $false
$revisedDistress = Get-Recovery $updatedShares $true
$odds = $distressProbability
$weightedLegacy = 0d
$weightedGrant = 0d
$weightedCorrected = 0d
$results = foreach ($id in $scenarios.Keys) {
    $legacy = Get-RebuiltValue $id $marketRate 'Base' $sharesBillions $originalCapitalAddOn
    $grantOnly = $legacy.Value * $sharesBillions / $updatedShares
    $corrected = Get-RebuiltValue $id $marketRate 'Base' $updatedShares $updatedCapitalAddOn
    $lower = Get-RebuiltValue $id ($marketRate - 0.01d) 'Base' $updatedShares $updatedCapitalAddOn
    $higher = Get-RebuiltValue $id ($marketRate + 0.01d) 'Base' $updatedShares $updatedCapitalAddOn
    $noBorrow = Get-RebuiltValue $id $marketRate 'NoBorrow' $updatedShares $updatedCapitalAddOn
    $held = Get-RebuiltValue $id $marketRate 'HoldRatios' $updatedShares $updatedCapitalAddOn
    $legacyValues = @($legacy.Value) + @($lower.Value, $higher.Value, $noBorrow.Value, $held.Value | ForEach-Object {
        ($_ * $updatedShares - $updatedCapitalAddOn + $originalCapitalAddOn) / $sharesBillions
    })
    for ($column = 0; $column -lt $legacyValues.Count; $column++) {
        Assert-Near ([decimal]::Round($legacyValues[$column], 2)) $modelPublishedPerAds[$id][$column] "$id published value $column"
    }
    $odds += $legacy.Probability
    $weightedLegacy += $legacy.Probability * $legacy.Value
    $weightedGrant += $legacy.Probability * $grantOnly
    $weightedCorrected += $legacy.Probability * $corrected.Value
    [pscustomobject] @{
        ID = $id; Legacy = $legacy.Value; GrantOnly = $grantOnly; Corrected = $corrected.Value
        Lower = $lower.Value; Higher = $higher.Value; NoBorrow = $noBorrow.Value; Held = $held.Value
        LegacyDetails = $legacy; CorrectedDetails = $corrected
    }
}
Assert-Near $odds 1d 'Probability sum'
Assert-Near ([decimal]::Round($weightedLegacy, 2)) 126.99d 'Published probability-weighted value'
if ($originalDistress.Value -ne 0d -or $revisedDistress.Value -ne 0d) { throw 'Update the weighted W5 recovery.' }

'Baseline: native RMB millions and fixed-rate USD billions'
foreach ($name in $history.Keys) { '{0,-20} {1,10:F0} {2,10:F6}' -f $name, $history[$name], (Convert-ToUsdBillion $history[$name]) }
[pscustomobject] @{
    Rate = $marketRate; Probability = $odds; Leverage = $capitalShare
    OpeningIC = Convert-ToUsdBillion ($startingPpe + $startingOther + $startingWc)
    SeptemberIC = Convert-ToUsdBillion $septIc; CashBridge = Convert-ToUsdBillion $bridgeCash
    OpeningShares = $sharesBillions; ClosingShares = $updatedShares; GrossZtoCash = Convert-ToUsdBillion $ztoProceedsRmb
    CorrectedGrossTreasury = Convert-ToUsdBillion ($unrestrictedOpening + $ztoProceedsRmb)
    OriginalExcess = $originalCapitalAddOn; CorrectedExcess = $updatedCapitalAddOn
    OriginalDistress = $originalDistress.Raw; CorrectedDistress = $revisedDistress.Raw
    OriginalWeighted = $weightedLegacy; GrantWeighted = $weightedGrant; CorrectedWeighted = $weightedCorrected
    GrantEffect = $weightedGrant - $weightedLegacy; ZtoEffect = $weightedCorrected - $weightedGrant
    AwsProxy = $awsOperatingIncome * 0.75d / ((Sum-Decimal $awsSegmentAssets) / 2d)
    AwsIncrementalProxy = ($awsOperatingIncome - 39.834d) * 0.75d / ($awsSegmentAssets[1] - $awsSegmentAssets[0])
} | Format-List | Out-String
'ID | Original | Grant only | Corrected | Lower rate | Higher rate | No borrowing | Held ratios'
foreach ($item in $results) {
    '{0} | {1:F6} | {2:F6} | {3:F6} | {4:F6} | {5:F6} | {6:F6} | {7:F6}' -f `
        $item.ID, $item.Legacy, $item.GrantOnly, $item.Corrected, $item.Lower, $item.Higher, $item.NoBorrow, $item.Held
}
foreach ($item in $results) {
    $detail = $item.CorrectedDetails
    $detail | Select-Object ID, PV10, PVT, Nopat11, Investment11, ReinvestShare, Owner11, Terminal10, DebtGrowthMismatch |
        Format-List | Out-String
    $first = $detail.Years[0]
    $sixth = $detail.Years[5]
    $last = $detail.Years[9]
    $yearNine = $detail.Years[8]
    $contributions = -(Sum-Decimal @($detail.Years | Where-Object FCFE -lt 0d | ForEach-Object FCFE))
    '{0} | First revenue {1:F4} | First gross % {2:F4} | First margin % {3:F4} | First capex {4:F4} | First FCFE {5:F4} | Contributions {6:F4} | P6 margin % {7:F4} | P10 margin % {8:F4} | P9-P10 incremental EBIT % {9:F4}' -f `
        $item.ID, $first.Sales, (100d * $first.Gross / $first.Sales), (100d * $first.Margin), $first.Capex,
        $first.FCFE, $contributions, (100d * $sixth.Margin), (100d * $last.Margin),
        (100d * ($last.EBIT - $yearNine.EBIT) / ($last.Sales - $yearNine.Sales))
    if ($Schedules) {
        $detail.Years | Format-Table -AutoSize | Out-String -Width 680
    }
}
