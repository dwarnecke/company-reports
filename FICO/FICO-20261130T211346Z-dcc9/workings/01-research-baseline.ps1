$ErrorActionPreference = 'Stop'

# Monetary inputs are in USD millions. Shares are in millions unless specified.
# Fair Isaac FY2026 Form 10-K, pp. 38-46, 57-60, Notes 3, 7-9 and 14-18.
$years = @(
    [pscustomobject]@{
        Year = 'FY2026'
        Revenue = 2534.873d
        OperatingIncome = 1265.694d
        NetIncome = 834.967d
        Pretax = 1100.050d
        Tax = 265.083d
        DA = 16.718d
        SBC = 185.457d
        CFO = 1072.065d
        PPE = 2.140d
        InternalSoftware = 35.550d
        Research = 209.307d
        AR = -62.346d
        Prepaid = -1.496d
        AP = 2.365d
        AccruedPay = 7.187d
        DeferredRevenue = 32.610d
        OtherLiabilities = 72.896d
        Restructuring = 27.293d
        Settlement = 65.000d
        InvestmentGain = 47.927d
        DivestitureGain = 0d
        Scores = 1652.222d
        ScoresCost = 162.360d
        Software = 882.651d
        SoftwareCost = 633.030d
        Corporate = 261.039d
        IntangibleAmortization = 0d
    }
    [pscustomobject]@{
        Year = 'FY2025'
        Revenue = 1990.869d
        OperatingIncome = 924.850d
        NetIncome = 651.946d
        Pretax = 802.595d
        Tax = 150.649d
        DA = 14.952d
        SBC = 156.667d
        CFO = 778.807d
        PPE = 8.922d
        InternalSoftware = 30.485d
        Research = 188.347d
        AR = -100.377d
        Prepaid = 0.610d
        AP = 9.849d
        AccruedPay = 10.065d
        DeferredRevenue = 29.740d
        OtherLiabilities = 31.566d
        Restructuring = 10.922d
        Settlement = 0d
        InvestmentGain = 0d
        DivestitureGain = 0d
        Scores = 1168.575d
        ScoresCost = 142.332d
        Software = 822.294d
        SoftwareCost = 574.600d
        Corporate = 181.498d
        IntangibleAmortization = 0d
    }
    [pscustomobject]@{
        Year = 'FY2024'
        Revenue = 1717.526d
        OperatingIncome = 733.629d
        NetIncome = 512.811d
        Pretax = 642.025d
        Tax = 129.214d
        DA = 13.827d
        SBC = 149.439d
        CFO = 632.964d
        PPE = 8.884d
        InternalSoftware = 16.667d
        Research = 171.940d
        AR = -34.144d
        Prepaid = -14.034d
        AP = 3.316d
        AccruedPay = 3.195d
        DeferredRevenue = 13.966d
        OtherLiabilities = 7.216d
        Restructuring = 0d
        Settlement = 0d
        InvestmentGain = 0d
        DivestitureGain = 0d
        Scores = 919.650d
        ScoresCost = 106.296d
        Software = 797.876d
        SoftwareCost = 540.347d
        Corporate = 186.898d
        IntangibleAmortization = 0.917d
    }
)

# Fair Isaac FY2023 Form 10-K, pp. 52 and 55. PPE is the as-filed line.
$historical = @(
    [pscustomobject]@{
        Year = 'FY2023'
        Revenue = 1513.557d
        OperatingIncome = 642.830d
        NetIncome = 429.375d
        DA = 14.638d
        SBC = 123.847d
        CFO = 468.915d
        PPE = 4.237d
        AR = -70.117d
        Prepaid = -11.904d
        AP = 2.236d
        AccruedPay = 4.631d
        DeferredRevenue = 18.763d
        OtherLiabilities = -7.057d
        Research = 159.950d
        Scores = 773.828d
        DivestitureGain = 1.941d
    }
    [pscustomobject]@{
        Year = 'FY2022'
        Revenue = 1377.270d
        OperatingIncome = 542.414d
        NetIncome = 373.541d
        DA = 20.465d
        SBC = 115.355d
        CFO = 509.450d
        PPE = 6.029d
        AR = -31.557d
        Prepaid = 7.368d
        AP = -2.802d
        AccruedPay = -3.637d
        DeferredRevenue = 23.547d
        OtherLiabilities = -28.830d
        Research = 146.758d
        Scores = 706.643d
        DivestitureGain = 0d
    }
    [pscustomobject]@{
        Year = 'FY2021'
        Revenue = 1316.536d
        OperatingIncome = 505.489d
        NetIncome = 392.084d
        DA = 25.592d
        SBC = 112.457d
        CFO = 423.817d
        PPE = 7.569d
        AR = 24.496d
        Prepaid = -5.722d
        AP = -2.354d
        AccruedPay = -13.144d
        DeferredRevenue = 4.486d
        OtherLiabilities = -20.502d
        Research = 171.231d
        Scores = 654.147d
        DivestitureGain = 100.139d
    }
)

# FY2026 Form 10-K cover, Notes 7, 8 and 13, and FY2026 Q4 Exhibit 99.1.
$octoberBasic = 21.380929d
$quarterBasic = 21.446d
$quarterDiluted = 21.559d
$outstandingRestrictedUnits = 0.212d
$outstandingPerformanceUnits = 0.042d
$outstandingMarketUnits = 0.039d
$septemberOptionIntrinsicValue = 6.483d
$septemberSharePrice = 592.47d
$termLoanFY2027 = 337.500d
$termLoanFY2028 = 847.500d
$revolverFY2030 = 700.000d
$notesFY2028 = 900.000d
$notesFY2033 = 1500.000d
$notesFY2034 = 1000.000d
$noteFairValue = 3082.000d
$debtIssuanceCosts = 25.896d
$cash = 217.599d
$financeLeases = 2.977d
$settlementPayable = 65.000d
$separationPayable = 22.794d
$investmentSaleReceivable = 47.927d
$asrSpend = 1500.000d
$asrInitialDelivery = 1.055103d
$asrFinalDelivery = 0.229640d

# FICO Scores Business Update, slide 8, and November 20 Preferred Program release.
$bureaus = 3d
$flatWholesale = 10d
$performanceWholesale = 4.95d
$performanceFundingFee = 33d

# Fannie Mae February 2026 Housing Forecast, same-vintage estimates in USD billions.
$calendar2024MortgageOriginations = 1695d
$calendar2025MortgageOriginations = 1948d

# FY2026 Q4 investor presentation slide 19 and FY2026 Q1 slide 14.
# FICO's quarterly bars are displayed in whole USD millions.
$mortgageScoresFY2026 = @(127d, 300d, 282d, 241d)
$mortgageScoresFY2025 = @(80d, 132d, 144d, 140d)
$b2bScoresFY2026 = 1422.193d
$b2bScoresFY2025 = 948.595d

$knownSum = [decimal]0.1 + [decimal]0.2
if ($knownSum -ne [decimal]0.3) { throw 'Decimal arithmetic check failed.' }
Write-Output 'Decimal check passed: 0.1 + 0.2 = 0.3.'

foreach ($year in $years) {
    $coreCashEffect = $year.AR + $year.Prepaid + $year.AP + $year.AccruedPay + $year.DeferredRevenue
    $allCashEffect = $coreCashEffect + $year.OtherLiabilities
    $capex = $year.PPE + $year.InternalSoftware
    $scoresIncome = $year.Scores - $year.ScoresCost
    $softwareIncome = $year.Software - $year.SoftwareCost
    $unallocatedExpense = $year.Corporate + $year.SBC + $year.IntangibleAmortization + $year.Restructuring
    if (($scoresIncome + $softwareIncome - $unallocatedExpense) -ne $year.OperatingIncome) {
        throw "Segment reconciliation failed for $($year.Year)."
    }
    [pscustomobject]@{
        Year = $year.Year
        Revenue = $year.Revenue
        OperatingIncome = $year.OperatingIncome
        NetIncome = $year.NetIncome
        DA = $year.DA
        SBC = $year.SBC
        CFO = $year.CFO
        PPE = $year.PPE
        InternalUseSoftware = $year.InternalSoftware
        CoreWorkingCapitalInvestment = -$coreCashEffect
        AllOperatingAssetLiabilityInvestment = -$allCashEffect
        CashCapex = $capex
        CFOAfterCashCapex = $year.CFO - $capex
        ReportedOperatingMarginPercent = 100d * $year.OperatingIncome / $year.Revenue
        OperatingIncomeBeforeIdentifiedCharges = $year.OperatingIncome + $year.Settlement + $year.Restructuring
        PretaxBeforeIdentifiedItems = $year.Pretax + $year.Settlement + $year.Restructuring - $year.InvestmentGain
        EffectiveTaxPercent = 100d * $year.Tax / $year.Pretax
        ScoresOperatingMarginPercent = 100d * $scoresIncome / $year.Scores
        SoftwareOperatingMarginPercent = 100d * $softwareIncome / $year.Software
        UnallocatedExpense = $unallocatedExpense
    } | Format-List
}

foreach ($year in $historical) {
    $coreCashEffect = $year.AR + $year.Prepaid + $year.AP + $year.AccruedPay + $year.DeferredRevenue
    [pscustomobject]@{
        Year = $year.Year
        Revenue = $year.Revenue
        OperatingIncome = $year.OperatingIncome
        NetIncome = $year.NetIncome
        DA = $year.DA
        SBC = $year.SBC
        CFO = $year.CFO
        PPE = $year.PPE
        CoreWorkingCapitalInvestment = -$coreCashEffect
        AllOperatingAssetLiabilityInvestment = -($coreCashEffect + $year.OtherLiabilities)
        OperatingIncomeExcludingDivestitureGain = $year.OperatingIncome - $year.DivestitureGain
    } | Format-List
}

$current = $years[0]
$prior = $years[1]
$scoresIncrease = $current.Scores - $prior.Scores
$softwareIncrease = $current.Software - $prior.Software
$faceDebt = $termLoanFY2027 + $termLoanFY2028 + $revolverFY2030 + $notesFY2028 + $notesFY2033 + $notesFY2034
$preferredTriMerge = $bureaus * $flatWholesale
$performanceTriMerge = $bureaus * $performanceWholesale
$currentMortgageScores = 0d
foreach ($amount in $mortgageScoresFY2026) { $currentMortgageScores += $amount }
$priorMortgageScores = 0d
foreach ($amount in $mortgageScoresFY2025) { $priorMortgageScores += $amount }
[pscustomobject]@{
    RevenueIncrease = $current.Revenue - $prior.Revenue
    ScoresRevenueIncrease = $scoresIncrease
    ScoresShareOfRevenueGrowthPercent = 100d * $scoresIncrease / ($current.Revenue - $prior.Revenue)
    ScoresIncrementalSegmentMarginPercent = 100d * ($scoresIncrease - ($current.ScoresCost - $prior.ScoresCost)) / $scoresIncrease
    SoftwareRevenueIncrease = $softwareIncrease
    SoftwareIncrementalSegmentMarginPercent = 100d * ($softwareIncrease - ($current.SoftwareCost - $prior.SoftwareCost)) / $softwareIncrease
    MortgageScoresFY2026Approximate = $currentMortgageScores
    MortgageScoresFY2025Approximate = $priorMortgageScores
    MortgageScoresGrowthPercent = 100d * ($currentMortgageScores - $priorMortgageScores) / $priorMortgageScores
    MortgageScoresShareOfFY2026RevenuePercent = 100d * $currentMortgageScores / $current.Revenue
    MortgageScoresShareOfFY2025RevenuePercent = 100d * $priorMortgageScores / $prior.Revenue
    MortgageScoresShareOfFY2026B2BPercent = 100d * $currentMortgageScores / $b2bScoresFY2026
    OtherB2BScoresFY2026Approximate = $b2bScoresFY2026 - $currentMortgageScores
    OtherB2BScoresFY2025Approximate = $b2bScoresFY2025 - $priorMortgageScores
    QuarterDilutiveShareIncrement = $quarterDiluted - $quarterBasic
    PointInTimeDilutedShareProxy = $octoberBasic + $quarterDiluted - $quarterBasic
    AwardInventoryShareIllustration = $octoberBasic + $outstandingRestrictedUnits + $outstandingPerformanceUnits + $outstandingMarketUnits + ($septemberOptionIntrinsicValue / $septemberSharePrice)
    ASRPricePerShare = $asrSpend / ($asrInitialDelivery + $asrFinalDelivery)
    FY2028PrincipalDue = $termLoanFY2028 + $notesFY2028
    GrossFaceDebt = $faceDebt
    DebtCarryingAmount = $faceDebt - $debtIssuanceCosts
    FaceDebtLessCash = $faceDebt - $cash
    FaceDebtAndFinanceLeasesLessCash = $faceDebt + $financeLeases - $cash
    FairValueDebtLessCash = $noteFairValue + $termLoanFY2027 + $termLoanFY2028 + $revolverFY2030 - $cash
    FaceDebtLessCashWithKnownNonOperatingBalances = $faceDebt - $cash + $settlementPayable + $separationPayable - $investmentSaleReceivable
    PreferredOneBorrowerTriMerge = $preferredTriMerge
    PerformanceOneBorrowerTriMergeBeforeFunding = $performanceTriMerge
    PerformanceOneBorrowerTriMergeWithFunding = $performanceTriMerge + $performanceFundingFee
    SimpleFundingCrossoverPercent = 100d * ($preferredTriMerge - $performanceTriMerge) / $performanceFundingFee
    Calendar2025MortgageOriginationDollarGrowthPercent = 100d * ($calendar2025MortgageOriginations - $calendar2024MortgageOriginations) / $calendar2024MortgageOriginations
} | Format-List
