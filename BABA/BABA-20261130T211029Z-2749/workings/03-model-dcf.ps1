param([switch] $Detailed, [switch] $Markdown)
$ErrorActionPreference = 'Stop'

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

function Get-Sum([decimal[]] $values) {
    $total = 0d
    foreach ($value in $values) { $total += $value }
    $total
}
function Get-Nonnegative([decimal] $amount) {
    if ($amount -lt 0d) { return 0d }
    $amount
}
function Get-Factor([decimal] $rate, [int] $periods) {
    $factor = 1d
    for ($period = 1; $period -le $periods; $period++) { $factor *= (1d + $rate) }
    $factor
}
function In-Usd([decimal] $rmbMillions) {
    $rmbMillions / $script:cnyPerUsd / 1000d
}
function Get-NetBorrowing([decimal] $investment, [decimal] $borrowingShare, [string] $id,
    [int] $period, [decimal] $ebit, [decimal] $interest) {
    $borrowing = $borrowingShare * $investment
    if ($borrowing -le 0d) { return $borrowing }
    $ceiling = $unusedAncillaryLineUsd + $unusedSecondRevolverUsd
    if ($id -eq 'W3' -and $period -le 6) {
        $ceiling = 2d * (In-Usd $latestHalfNetBankBorrowingRmb)
    } elseif ($id -eq 'W4') {
        $ceiling = In-Usd $latestHalfNetBankBorrowingRmb
        if ($ebit -lt $weakCreditMinCoverage * $interest) { $ceiling = 0d }
    }
    if ($borrowing -gt $ceiling) { return $ceiling }
    $borrowing
}
function Get-Interpolation([int] $period, [int[]] $years, [object[]] $points) {
    for ($index = 0; $index -lt ($years.Count - 1); $index++) {
        if ($period -le $years[$index + 1]) {
            $span = [decimal] ($years[$index + 1] - $years[$index])
            $fraction = [decimal] ($period - $years[$index]) / $span
            $start = [decimal[]] @($points[$index])
            $end = [decimal[]] @($points[$index + 1])
            for ($column = 0; $column -lt $start.Count; $column++) {
                $start[$column] + $fraction * ($end[$column] - $start[$column])
            }
            return
        }
    }
    throw "No anchor for period $period."
}
function Confirm-Balance([decimal] $assets, [decimal] $claims, [string] $where) {
    if ($assets - $claims -gt 0.00000001d -or $claims - $assets -gt 0.00000001d) {
        throw "Balance check failed at $where. Assets $assets and claims $claims."
    }
}
function Get-FirstYearRevenue($scenario, [string] $months) {
    for ($segment = 0; $segment -lt $firstHalfRmb.Count; $segment++) {
        $december = $decemberQuarterRmb[$segment] * $decemberShare[$segment]
        $march = $decemberQuarterRmb[$segment] * $marchQuarterFactor[$segment]
        $nextHalf = $firstHalfRmb[$segment] * (1d + $scenario.FirstHalfGrowth[$segment])
        $nextOctNov = $decemberQuarterRmb[$segment] * (1d - $decemberShare[$segment]) *
            (1d + $scenario.OctoberNovemberGrowth[$segment])
        if ($months -eq 'FY27') { In-Usd ($december + $march) }
        else { In-Usd ($nextHalf + $nextOctNov) }
    }
}
function Invoke-Scenario([string] $id, $scenario, [decimal] $discountRate, [string] $mode) {
    [decimal] $borrowingShare = $leverage
    if ($mode -eq 'NoBorrowing') { $borrowingShare = 0d }
    [decimal] $returnOnCapital = $scenario.MoatReturn
    if ($returnOnCapital -eq 0) { $returnOnCapital = $discountRate }
    [decimal] $growth = $scenario.TerminalGrowth
    if ($growth -ge $discountRate) { throw 'Terminal growth must be below discount rate.' }

    [decimal[]] $stubFy27 = Get-FirstYearRevenue $scenario 'FY27'
    [decimal[]] $stubFy28 = Get-FirstYearRevenue $scenario 'FY28'
    [decimal[]] $segmentRevenue = for ($segment = 0; $segment -lt $stubFy27.Count; $segment++) {
        $stubFy27[$segment] + $stubFy28[$segment]
    }
    $assetsPpe = $openingPpe
    $assetsOther = $openingOther
    $debt = $openingDebt
    $commonEquity = $openingCommonEquity
    $wc = $openingWorkingCapital
    $discountFactor = 1d
    $pvCash = 0d
    $rows = @()
    for ($period = 1; $period -le 10; $period++) {
        if ($period -gt 1) {
            [decimal[]] $rates = Get-Interpolation $period @(2, 4, 6, 10) $scenario.RevenueGrowth
            for ($segment = 0; $segment -lt $segmentRevenue.Count; $segment++) {
                $segmentRevenue[$segment] *= (1d + $rates[$segment])
            }
        }
        $grossSales = Get-Sum $segmentRevenue
        $revenue = $grossSales * (1d - $eliminationRatio)
        if ($period -eq 1) { $priorRevenue = $openingTtmRevenue }
        else { $priorRevenue = $rows[-1].Revenue }
        $salesGrowth = $revenue / $priorRevenue - 1d
        $grossProfit = 0d
        [decimal[]] $margins = Get-Interpolation $period @(1, 3, 6, 10) $scenario.GrossMargin
        for ($segment = 0; $segment -lt $segmentRevenue.Count; $segment++) {
            $grossProfit += $segmentRevenue[$segment] * $margins[$segment] * (1d - $eliminationRatio)
        }
        [decimal[]] $operatingCosts = Get-Interpolation $period @(1, 3, 6, 10) $scenario.OperatingCosts
        $salesExpense = $operatingCosts[0] * $revenue
        $rd = $operatingCosts[1] * $revenue
        $ga = $operatingCosts[2] * $revenue
        $amortization = $intangAmortizationRate * $revenue
        $ebit = $grossProfit - $salesExpense - $rd - $ga - $amortization
        $wcRatio = [decimal] (Get-Interpolation $period @(1, 3, 6, 10) $scenario.WorkingCapital)
        if ($mode -eq 'HeldRatios' -and $period -gt 6) {
            $ebit = $revenue * $preFade.EbitMargin
            $wcRatio = $preFade.WcRatio
        }
        $endWc = $revenue * $wcRatio
        $wcInvestment = $endWc - $wc
        $otherInvestment = $revenue * [decimal] (Get-Interpolation $period @(1, 3, 6, 10) $scenario.OtherReinvestment)
        $taxRate = [decimal] (Get-Interpolation $period @(1, 3, 6, 10) $scenario.Tax)
        $interestRate = [decimal] (Get-Interpolation $period @(1, 3, 6, 10) $scenario.Interest)
        $interest = $debt * $interestRate
        $pretax = $ebit - $interest
        $earlyTaxSaving = 0d
        if ($period -le $scenario.EarlyTaxSavingsRmb.Count) {
            $earlyTaxSaving = In-Usd $scenario.EarlyTaxSavingsRmb[$period - 1]
        }
        $cashTax = Get-Nonnegative ($pretax * $taxRate - $earlyTaxSaving)
        $nciCharge = $baseNciRevenueRate * $revenue
        $netIncome = $pretax - $cashTax - $nciCharge
        $nopat = $ebit - (Get-Nonnegative ($ebit * $taxRate - $earlyTaxSaving))

        $depreciationRate = [decimal] (Get-Interpolation $period @(1, 3, 6, 10) $scenario.AssetDepreciation)
        $depreciationBase = $assetsPpe * $depreciationRate
        if ($period -eq 1) {
            $capex = In-Usd ($decemberQuarterCapexRmb / 3d + $marchQuarterCapexRmb + $scenario.AprNovCapexRmb)
        } elseif ($period -le 6) {
            $capex = $revenue * $scenario.CapexRatios[$period - 2]
        } else {
            $targetInvestment = $growth / $returnOnCapital * $nopat
            $steadyCapex = ($depreciationBase + $amortization + $targetInvestment - $wcInvestment - $otherInvestment) /
                (1d - $newAssetDepreciationRate)
            $fade = [decimal] ($period - 6) / 4d
            $capex = (1d - $fade) * $preFade.CapexRatio * $revenue + $fade * $steadyCapex
        }
        $da = $depreciationBase + $capex * $newAssetDepreciationRate + $amortization
        if ($mode -eq 'HeldRatios' -and $period -gt 6) {
            $capex = $preFade.CapexRatio * $revenue
            $da = $preFade.DaRatio * $revenue
        }
        $netInvestment = $capex - $da + $wcInvestment + $otherInvestment
        $netBorrowing = Get-NetBorrowing $netInvestment $borrowingShare $id $period $ebit $interest
        $ownerCash = $netIncome - $netInvestment + $netBorrowing

        $assetsPpe += $capex - ($da - $amortization)
        $assetsOther += $otherInvestment - $amortization
        $wc = $endWc
        $debt += $netBorrowing
        $commonEquity += $netIncome - $ownerCash
        $investedCapital = $wc + $assetsPpe + $assetsOther
        Confirm-Balance $investedCapital ($debt + $commonEquity + $nciCapital) "period $period"
        $discountFactor *= 1d + $discountRate
        $pvCash += $ownerCash / $discountFactor

        $row = [pscustomobject] @{
            Period = $period; End = $valuationDate.AddYears($period).ToString('yyyy-MM-dd')
            Segments = $segmentRevenue.Clone(); Eliminations = $revenue - $grossSales
            Revenue = $revenue; RevenueGrowth = $salesGrowth
            GrossProfit = $grossProfit; SalesExpense = $salesExpense; RD = $rd; GA = $ga
            Amortization = $amortization; Ebit = $ebit; EbitMargin = $ebit / $revenue
            Interest = $interest; Tax = $cashTax; NCI = $nciCharge; NetIncome = $netIncome
            Nopat = $nopat; DA = $da; Capex = $capex; WcInvestment = $wcInvestment
            OtherInvestment = $otherInvestment; NetInvestment = $netInvestment; Borrowing = $netBorrowing
            FCFE = $ownerCash; PvFCFE = $ownerCash / $discountFactor
            OperatingCash = $operatingCashRatio * $revenue
            TradeNwc = $wc - $operatingCashRatio * $revenue
            Wc = $wc; PPE = $assetsPpe; OtherAssets = $assetsOther; InvestedCapital = $investedCapital
            Debt = $debt; CommonEquity = $commonEquity
            CapexRatio = $capex / $revenue; DaRatio = $da / $revenue; WcRatio = $wcRatio
            TaxRate = $taxRate; InterestRate = $interestRate
        }
        $rows += $row
        if ($period -eq 6) { $preFade = $row }
        if ($period -eq 10 -and $mode -ne 'HeldRatios') {
            Confirm-Balance $netInvestment ($growth / $returnOnCapital * $nopat) 'terminal reinvestment transition'
        }
    }

    $last = $rows[-1]
    $terminalRevenue = $last.Revenue * (1d + $growth)
    $terminalEbit = $terminalRevenue * $last.EbitMargin
    $terminalNopat = $terminalEbit * (1d - $last.TaxRate)
    $terminalInterest = $last.Debt * $last.InterestRate
    $terminalPretax = $terminalEbit - $terminalInterest
    $terminalTax = Get-Nonnegative ($terminalPretax * $last.TaxRate)
    $terminalNetIncome = $terminalPretax - $terminalTax - $terminalRevenue * $baseNciRevenueRate
    $terminalNetInvestment = $growth / $returnOnCapital * $terminalNopat
    $terminalBorrowing = $borrowingShare * $terminalNetInvestment
    $terminalFCFE = $terminalNetIncome - $terminalNetInvestment + $terminalBorrowing
    $terminalValue = $terminalFCFE / ($discountRate - $growth)
    $pvTerminal = $terminalValue / $discountFactor
    $raw = ($pvCash + $pvTerminal + $excessAssets) / $sharesBillions

    [pscustomobject] @{
        Rows = $rows; Raw = $raw; Value = (Get-Nonnegative $raw); PvCash = $pvCash; PvTerminal = $pvTerminal
        TerminalValue = $terminalValue; TerminalRevenue = $terminalRevenue; TerminalEbit = $terminalEbit
        TerminalNopat = $terminalNopat; TerminalInterest = $terminalInterest; TerminalTax = $terminalTax
        TerminalIncome = $terminalNetIncome; TerminalInvestment = $terminalNetInvestment
        TerminalBorrowing = $terminalBorrowing; TerminalFCFE = $terminalFCFE
        Return = $returnOnCapital; ReinvestmentShare = $terminalNetInvestment / $terminalNopat
        StubFy27 = $stubFy27; StubFy28 = $stubFy28
        PreFade = $preFade
    }
}

if ((Get-Factor 0.10d 2) -ne 1.21d -or (100d / (Get-Factor 0.25d 1)) -ne 80d) {
    throw 'Known discount-factor calculation failed.'
}
$cnyPerUsd = $cnyPerEur / $usdPerEur
$discountRate = $treasuryYield + $equityRiskPremium
$eliminationRatio = ((Get-Sum $firstHalfRmb) - $firstHalfConsolidatedRmb) / (Get-Sum $firstHalfRmb)
Confirm-Balance (Get-Sum $lastQuarterRmb) ($lastQuarterConsolidatedRmb + 19382d) 'September revenue'
$grossDebt = In-Usd (Get-Sum $september.Debt)
$netDebtExInvoice = $grossDebt - (In-Usd $invoiceFinanceRmb)
$investmentDeferredTax = In-Usd ($marchInvestmentDtrRmb + $september.DeferredTax - $marchTotalDtrRmb)
$nonTreasuryRmb = $september.OtherInvestmentsCurrent + $september.OtherInvestmentsLong -
    ($september.Treasury - $september.Cash - $september.ShortInvestments)
$septemberTradingWc = In-Usd ($september.TradeAssets + $september.Restricted - $september.TradeLiabilities -
    $september.MerchantDeposits - $september.CustomerAdvances - $september.TaxPayable - $invoiceFinanceRmb)
$septemberOpCash = (In-Usd $september.RevenueTtm) * $operatingCashRatio
$septemberWorkingCapital = $septemberTradingWc + $septemberOpCash
$septemberPpe = In-Usd $september.NetPpe
$septemberOther = In-Usd ($september.Intangibles + $september.Goodwill + $september.OtherLongAssets -
    $september.OtherLongLiabilities - $september.DeferredRevenue - $september.DeferredTax)
$septemberOther += $investmentDeferredTax
$septemberIC = $septemberWorkingCapital + $septemberPpe + $septemberOther
$nciCapital = In-Usd $september.Noncontrolling
$leverage = $netDebtExInvoice / $septemberIC
$bookReconciliation = $netDebtExInvoice + (In-Usd ($september.TotalEquity + $september.Mezzanine -
    $september.Treasury - $nonTreasuryRmb - $september.EquityMethod)) + $investmentDeferredTax + $septemberOpCash
Confirm-Balance $septemberIC $bookReconciliation 'September invested capital'

$octNovRevenueRmb = 0d
for ($segment = 0; $segment -lt $decemberQuarterRmb.Count; $segment++) {
    $octNovRevenueRmb += $decemberQuarterRmb[$segment] * (1d - $decemberShare[$segment])
}
$octNovRevenue = (In-Usd $octNovRevenueRmb) * (1d - $eliminationRatio)
$priorOctNov = $octNovRevenue - (In-Usd (($decemberQuarterRmb[0] - $priorDecemberMerchantRmb) *
    (1d - $decemberShare[0]) + ($decemberQuarterRmb[5] - $priorDecemberCloudRmb) *
    (1d - $decemberShare[5]))) * (1d - $eliminationRatio)
$openingTtmRevenue = (In-Usd $september.RevenueTtm) + $octNovRevenue - $priorOctNov
$openingOpCash = $operatingCashRatio * $openingTtmRevenue
$bridgeWcInvestment = (In-Usd $bridgeTradeNwcUseRmb) + $openingOpCash - $septemberOpCash
$bridgeCapex = In-Usd ($decemberQuarterCapexRmb * 2d / 3d)
$bridgePpeDepreciation = $septemberPpe * 0.147d / 6d + 0.03d * $bridgeCapex
$bridgeAmortization = $octNovRevenue * $intangAmortizationRate
$bridgeOtherInvestment = In-Usd $bridgeOtherReinvestmentRmb
$bridgeEbit = $octNovRevenue * ($bridgeGrossMargin - $bridgeSalesRatio - $bridgeRdRatio - $bridgeGaRatio) -
    $bridgeAmortization
$bridgeInterest = $netDebtExInvoice * $bridgeInterestRate / 6d
$bridgePretax = $bridgeEbit - $bridgeInterest
$bridgeTax = Get-Nonnegative ($bridgePretax * $bridgeTaxRate)
$bridgeNetIncome = $bridgePretax - $bridgeTax - $octNovRevenue * $baseNciRevenueRate
$bridgeNetInvestment = $bridgeCapex - $bridgePpeDepreciation - $bridgeAmortization +
    $bridgeWcInvestment + $bridgeOtherInvestment
$bridgeNetFinancing = In-Usd $bridgeDisclosedNetFinancingRmb
$treasuryChange = $bridgeNetIncome - $bridgeNetInvestment + $bridgeNetFinancing
$openingPpe = $septemberPpe + $bridgeCapex - $bridgePpeDepreciation
$openingOther = $septemberOther + $bridgeOtherInvestment - $bridgeAmortization
$openingWorkingCapital = $septemberWorkingCapital + $bridgeWcInvestment
$openingDebt = $netDebtExInvoice + $bridgeNetFinancing
$openingIC = $openingPpe + $openingOther + $openingWorkingCapital
$openingCommonEquity = $septemberIC - $netDebtExInvoice - $nciCapital + $bridgeNetIncome - $treasuryChange
Confirm-Balance $openingIC ($openingCommonEquity + $nciCapital + $openingDebt) 'valuation-date bridge'
$openingTreasury = (In-Usd $september.Treasury) + $treasuryChange
$accessibleTreasury = ($openingTreasury - $openingOpCash) * $accessibleTreasuryFraction
$portfolioValue = (In-Usd $nonTreasuryRmb) * $nonTreasuryRecoveryFraction
$equityMethodValue = (In-Usd $september.EquityMethod) * $equityMethodRecoveryFraction
$extraClaims = $investmentDeferredTax + (In-Usd $september.Mezzanine)
$excessAssets = $accessibleTreasury + $portfolioValue + $equityMethodValue - $extraClaims

$distressAssets = $openingTreasury * $distressRecovery.Treasury + (In-Usd $nonTreasuryRmb) * $distressRecovery.Securities +
    (In-Usd $september.EquityMethod) * $distressRecovery.EquityMethod + (In-Usd $september.Restricted) * $distressRecovery.Restricted +
    (In-Usd $september.TradeAssets) * $distressRecovery.TradeAssets + $openingPpe * $distressRecovery.NetPpe +
    (In-Usd $september.OtherLongAssets) * $distressRecovery.OtherLongAssets +
    (In-Usd ($september.Intangibles + $september.Goodwill)) * $distressRecovery.IntangiblesAndGoodwill
$distressCosts = $distressAssets * $distressRecovery.Administration
$distressClaims = In-Usd ($september.TotalLiabilities + $september.Mezzanine + $september.Noncontrolling)
$distressRaw = ($distressAssets - $distressCosts - $distressClaims) / $sharesBillions
$distressValue = Get-Nonnegative $distressRaw

$history = for ($index = 0; $index -lt $historicalCapital.Count; $index++) {
    $cap = [decimal[]] $historicalCapital[$index]
    $ic = In-Usd ($cap[0] - $cap[1] + $cap[2] - $cap[3] + $cap[4] + $cap[5] * $operatingCashRatio)
    $taxRow = [decimal[]] $historicalTax[$index]
    $taxBenchmark = $taxRow[1] / $taxRow[2]
    $cashTaxBenchmark = $taxRow[3] / $taxRow[2]
    $nopatBenchmark = (In-Usd $taxRow[0]) * (1d - $statutoryOperatingTaxRate)
    $denominator = $ic
    if ($index -gt 0) { $denominator = ($ic + $previousIc) / 2d }
    [pscustomobject] @{
        FY = 2024 + $index; IC = $ic; EffectiveTax = $taxBenchmark; CashTax = $cashTaxBenchmark
        ROIC = $nopatBenchmark / $denominator
    }
    $previousIc = $ic
}
$awsProxy = $awsOperatingIncome * 0.75d / (($awsSegmentAssets[0] + $awsSegmentAssets[1]) / 2d)

$summary = [ordered] @{}
$weightedValue = $distressValue * $distressProbability
$probabilitySum = $distressProbability
foreach ($id in $scenarios.Keys) {
    $scenario = $scenarios[$id]
    $base = Invoke-Scenario $id $scenario $discountRate 'Base'
    $lowerRate = Invoke-Scenario $id $scenario ($discountRate - 0.01d) 'Rate'
    $higherRate = Invoke-Scenario $id $scenario ($discountRate + 0.01d) 'Rate'
    $noBorrowing = Invoke-Scenario $id $scenario $discountRate 'NoBorrowing'
    $held = Invoke-Scenario $id $scenario $discountRate 'HeldRatios'
    $summary[$id] = [pscustomobject] @{
        Base = $base; Lower = $lowerRate; Higher = $higherRate; NoBorrow = $noBorrowing; Held = $held
    }
    if ($base.Rows[-1].RevenueGrowth - $scenario.TerminalGrowth -gt 0.02d -or
        $scenario.TerminalGrowth - $base.Rows[-1].RevenueGrowth -gt 0.02d) {
        throw "Period-10 growth is outside the permitted range for $id."
    }
    $weightedValue += $base.Value * $scenario.Probability
    $probabilitySum += $scenario.Probability
}
if ($probabilitySum -ne 1d) { throw 'Probabilities do not sum to one.' }

function Get-Display($values) {
    ($values | ForEach-Object { if ($_ -is [decimal]) { $_.ToString('0.00') } else { $_ } }) -join ' | '
}
function Write-ModelRow($values) {
    Write-Output ('| ' + (Get-Display $values) + ' |')
}
[pscustomobject] @{
    ValuationDate = $valuationDate.ToString('yyyy-MM-dd'); Rate = $discountRate; Shares = $sharesBillions
    Currency = $cnyPerUsd; EliminationRatio = $eliminationRatio; L = $leverage
    GrossDebt = $grossDebt; SeptemberInvestedCapital = $septemberIC; SeptemberOpCash = $septemberOpCash
    SeptemberTradingWC = $septemberTradingWc; SeptemberOther = $septemberOther; OpeningInvestedCapital = $openingIC
    OpeningOpCash = $openingOpCash; OpeningTradingWC = $openingWorkingCapital - $openingOpCash; OpeningPPE = $openingPpe
    OpeningOther = $openingOther; OpeningDebt = $openingDebt; OpeningNCI = $nciCapital; OpeningCommonEquity = $openingCommonEquity
    OctNovRevenue = $octNovRevenue; OctNovPriorRevenue = $priorOctNov; OpeningTtmRevenue = $openingTtmRevenue
    BridgeCapex = $bridgeCapex; BridgeDAndA = $bridgePpeDepreciation + $bridgeAmortization
    BridgeWorkingCapital = $bridgeWcInvestment; BridgeOther = $bridgeOtherInvestment
    BridgeEbit = $bridgeEbit; BridgeInterest = $bridgeInterest; BridgeTax = $bridgeTax
    BridgeNetIncome = $bridgeNetIncome; BridgeTreasuryChange = $treasuryChange
    OpeningTreasury = $openingTreasury; AccessibleTreasury = $accessibleTreasury
    PortfolioValue = $portfolioValue; EquityMethodValue = $equityMethodValue; ExtraClaims = $extraClaims
    PortfolioDtr = $investmentDeferredTax; ExcessAssets = $excessAssets; AWSReturnProxy = $awsProxy
    DistressAssets = $distressAssets; DistressCosts = $distressCosts; DistressClaims = $distressClaims
    DistressRaw = $distressRaw; DistressFloor = $distressValue; WeightedValue = $weightedValue
} | Format-List | Out-String
Write-ModelRow @('FY', 'IC', 'GAAP tax %', 'cash tax %', 'ROIC %')
foreach ($row in $history) {
    Write-ModelRow @($row.FY, $row.IC, ($row.EffectiveTax * 100d), ($row.CashTax * 100d), ($row.ROIC * 100d))
}
foreach ($id in $summary.Keys) {
    $result = $summary[$id]
    $base = $result.Base
    Write-Host $id
    Write-ModelRow @('PV flows', 'PV terminal', 'raw', 'floored', 'minus bp', 'plus bp', 'no borrowing', 'held ratios')
    Write-ModelRow @($base.PvCash, $base.PvTerminal, $base.Raw, $base.Value, $result.Lower.Value,
        $result.Higher.Value, $result.NoBorrow.Value, $result.Held.Value)
    Write-ModelRow @('g %', 'R %', 'reinvest %', 'rev11', 'EBIT11', 'NOPAT11', 'interest11', 'tax11', 'NI11', 'investment11', 'borrow11', 'FCFE11', 'TV10')
    Write-ModelRow @(($scenarios[$id].TerminalGrowth * 100d), ($base.Return * 100d), ($base.ReinvestmentShare * 100d),
        $base.TerminalRevenue, $base.TerminalEbit, $base.TerminalNopat, $base.TerminalInterest,
        $base.TerminalTax, $base.TerminalIncome, $base.TerminalInvestment, $base.TerminalBorrowing, $base.TerminalFCFE, $base.TerminalValue)
    if ($Detailed -or $Markdown) {
        Write-ModelRow @('P', 'CMR', 'Direct', 'Quick', 'Intl', 'Wholesale', 'Cloud', 'AI Labs', 'Other', 'Elim', 'Revenue')
        foreach ($stub in @(@{ Label = 'Dec-Mar'; Segments = $base.StubFy27 },
                @{ Label = 'Apr-Nov'; Segments = $base.StubFy28 })) {
            $stubGross = Get-Sum $stub.Segments
            Write-ModelRow (@($stub.Label) + $stub.Segments + @((-$stubGross * $eliminationRatio),
                ($stubGross * (1d - $eliminationRatio))))
        }
        foreach ($row in $base.Rows) {
            Write-ModelRow (@($row.Period) + $row.Segments + @($row.Eliminations, $row.Revenue))
        }
        Write-ModelRow @('P', 'Gross profit', 'Sales', 'R&D', 'G&A', 'Amort', 'EBIT', 'Margin %', 'Interest', 'Tax', 'NCI', 'NI common')
        foreach ($row in $base.Rows) {
            Write-ModelRow @($row.Period, $row.GrossProfit, $row.SalesExpense, $row.RD, $row.GA, $row.Amortization,
                $row.Ebit, ($row.EbitMargin * 100d), $row.Interest, $row.Tax, $row.NCI, $row.NetIncome)
        }
    }
    Write-ModelRow @('P', 'Revenue', 'Growth %', 'EBIT %', 'D&A', 'Capex', 'WC use', 'Other', 'Borrow', 'FCFE', 'PV')
    foreach ($row in $base.Rows) {
        Write-ModelRow @($row.Period, $row.Revenue, ($row.RevenueGrowth * 100d), ($row.EbitMargin * 100d), $row.DA,
            $row.Capex, $row.WcInvestment, $row.OtherInvestment, $row.Borrowing, $row.FCFE, $row.PvFCFE)
    }
    if ($Detailed -or $Markdown) {
        Write-ModelRow @('P', 'Op cash', 'Trade WC', 'PPE', 'Other op assets net', 'IC', 'Debt', 'Common op equity')
        foreach ($row in $base.Rows) {
            Write-ModelRow @($row.Period, $row.OperatingCash, $row.TradeNwc, $row.PPE, $row.OtherAssets,
                $row.InvestedCapital, $row.Debt, $row.CommonEquity)
        }
    }
    Write-ModelRow @('P6 margin %', 'P6 capex %', 'P6 D&A %', 'P6 WC %', 'P10 capex %', 'P10 D&A %', 'P10 WC %')
    Write-ModelRow @(($base.PreFade.EbitMargin * 100d), ($base.PreFade.CapexRatio * 100d), ($base.PreFade.DaRatio * 100d),
        ($base.PreFade.WcRatio * 100d), ($base.Rows[-1].CapexRatio * 100d),
        ($base.Rows[-1].DaRatio * 100d), ($base.Rows[-1].WcRatio * 100d))
}
