# Johnson & Johnson FY2025 Form 10-K, consolidated earnings and cash flows,
# Note 17 and Note 7. Q3 2026 Form 10-Q, consolidated earnings and cash flows,
# Note 8 and Note 9. Currency amounts are USD millions; shares are millions.
# Array order: FY2025, FY2024, FY2023, 9M2026, 9M2025.
$financials = [ordered]@{
    Sales             = [decimal[]]@(94193, 88821, 85159, 74771, 69629)
    CostOfProducts    = [decimal[]]@(30256, 27471, 26553, 24254, 22288)
    SGandA            = [decimal[]]@(23676, 22869, 21512, 18751, 16923)
    RAndD             = [decimal[]]@(14665, 17232, 15085, 11832, 10413)
    IPRDImpairment    = [decimal[]]@(81, 211, 313, 375, 0)
    Restructuring     = [decimal[]]@(228, 234, 489, 247, 144)
    OtherExpenseNet   = [decimal[]]@(-7209, 4694, 6634, 6405, -7692)
    InterestIncome    = [decimal[]]@(1056, 1332, 1261, 634, 819)
    InterestExpense   = [decimal[]]@(971, 755, 772, 770, 757)
    PretaxIncome      = [decimal[]]@(32581, 16687, 15062, 12771, 27615)
    NetIncome         = [decimal[]]@(26804, 14066, 35153, 10979, 21688)
    NetIncomeCont     = [decimal[]]@(26804, 14066, 13326, 10979, 21688)
    DepAmort          = [decimal[]]@(7503, 7339, 7486, 6080, 5492)
    StockComp         = [decimal[]]@(1354, 1176, 1162, 1115, 1045)
    ReceivablesUse    = [decimal[]]@(1781, 406, 624, 1759, 2172)
    InventoryUse      = [decimal[]]@(1450, 1128, 1323, 1152, 1404)
    PayablesSource    = [decimal[]]@(2377, 1621, 2346, 1449, 1111)
    OtherAssetsUse    = [decimal[]]@(6167, -1717, 3480, -1421, 7653)
    OtherLiabsSource  = [decimal[]]@(-5697, 33, 5588, 1084, -6196)
    CashFromOps       = [decimal[]]@(24530, 24266, 22791, 18850, 17221)
    Capex             = [decimal[]]@(4832, 4424, 4543, 3732, 2995)
    Acquisitions      = [decimal[]]@(17541, 15146, 0, 352, 14459)
    AcquiredIPRDCash  = [decimal[]]@(385, 1783, 470, 995, 385)
    OtherInvestingUse = [decimal[]]@(162, 174, -12, 199, 99)
    DisposalProceeds  = [decimal[]]@(720, 675, 358, 88, 408)
    AcquiredIPRDCharge = [decimal[]]@(109, 1841, 483, 964, 109)
    IntangibleAmortApprox = [decimal[]]@(4600, 4500, 4500, 3700, 3400)
    PharmaSales       = [decimal[]]@(60401, 56964, 54759, 48567, 44638)
    MedTechSales      = [decimal[]]@(33792, 31857, 30400, 26204, 24991)
    PharmaPretax      = [decimal[]]@(22266, 18919, 18246, 16632, 17208)
    MedTechPretax     = [decimal[]]@(4113, 3740, 4669, 3192, 3912)
    CorporateExpense  = [decimal[]]@(-6202, 5972, 7853, 7053, -6495)
    DilutedAvg        = [decimal[]]@('2429.4', '2429.4', '2560.4', '2445.8', '2424.8')
}
$latestBasicShares = [decimal]'2407.310266' # October 15, 2026, 10-Q cover.
$quarterBasicAvg = [decimal]'2409.6'
$quarterDilutedAvg = [decimal]'2448.6'
$quarterOptions = [decimal]'95.1'
$quarterTreasuryShares = [decimal]'56.1'
$quarterCurrentDebt = [decimal]8852
$quarterLongDebt = [decimal]35799
$quarterCash = [decimal]16910
$quarterMarketableSecurities = [decimal]318
$quarterCurrentBondsApprox = [decimal]3200
$fy25BondMaturities = [decimal[]]@(2000, 3216, 3128, 2153, 2689, 28252)
$fy25Debt = [decimal]47933
$fy25Cash = [decimal]19709
$fy25MarketableSecurities = [decimal]393
$fy25TalcReversalApprox = [decimal]7000
$fy24TalcChargeApprox = [decimal]5100
$fy23TalcChargeApprox = [decimal]7000
$ytd26TalcCharge = [decimal]5500
$ytd25TalcReversalApprox = [decimal]7000
$fy25PharmaCOGS = [decimal]15646
$fy25MedTechCOGS = [decimal]14549
$fy25PharmaSGandA = [decimal]11375
$fy25MedTechSGandA = [decimal]11354
$fy25PharmaRAndD = [decimal]11827
$fy25MedTechRAndD = [decimal]2838
$fy25DarzalexSales = [decimal]14351
$fy25DarzalexRoyaltyApprox = [decimal]2400
$fy25TremfyaSales = [decimal]5155
$fy25TremfyaRoyaltyRateApprox = [decimal]'0.05'
# Form 10-K Item 7 and Form 10-Q Part I Item 2. Columns: FY25, 9M26, 9M25.
$productSales = [ordered]@{
    Darzalex     = [decimal[]]@(14351, 12410, 10448)
    Tremfya      = [decimal[]]@(5155, 6050, 3566)
    Stelara      = [decimal[]]@(6078, 2112, 4848)
    Carvykti     = [decimal[]]@(1887, 1964, 1332)
    Erleada      = [decimal[]]@(3574, 2967, 2615)
    Caplyta      = [decimal[]]@(700, 1029, 451)
    Orthopaedics = [decimal[]]@(9258, 7146, 6820)
}
$fy25WholesalerShares = [decimal[]]@('21.8', '15.5', '11.1')

$ErrorActionPreference = 'Stop'
$known = [decimal]100 / ([decimal]'1.1' * [decimal]'1.1')
if ([decimal]::Round($known, 4) -ne [decimal]'82.6446') { throw 'Decimal check failed' }
Write-Output "Known calculation rounds to $([decimal]::Round($known, 4))"

$periods = foreach ($index in 0..4) {
    $period = [ordered]@{}
    foreach ($key in $financials.Keys) { $period[$key] = $financials[$key][$index] }
    $period.OperatingBeforeOther = $period.Sales - $period.CostOfProducts - $period.SGandA -
        $period.RAndD - $period.IPRDImpairment - $period.Restructuring
    $period.EBITIncludingOther = $period.PretaxIncome + $period.InterestExpense - $period.InterestIncome
    if ($period.OperatingBeforeOther - $period.OtherExpenseNet -ne $period.EBITIncludingOther) {
        throw "Earnings reconciliation failed for input column $index"
    }
    $period.CoreWorkingCapitalUse = $period.ReceivablesUse + $period.InventoryUse - $period.PayablesSource
    $period.OtherAssetsLiabilitiesUse = $period.OtherAssetsUse - $period.OtherLiabsSource
    $period.CFOAfterCapex = $period.CashFromOps - $period.Capex
    if ($period.PharmaPretax + $period.MedTechPretax - $period.CorporateExpense -ne $period.PretaxIncome) {
        throw "Segment reconciliation failed for input column $index"
    }
    $period
}

$fy25, $fy24, $fy23, $nine26, $nine25 = $periods
$rows = foreach ($key in $fy25.Keys) {
    $ttm = $fy25[$key] + $nine26[$key] - $nine25[$key]
    if ($key -eq 'DilutedAvg') {
        $ttm = $fy25[$key] + ([decimal]3 / [decimal]4) * ($nine26[$key] - $nine25[$key])
    }
    [pscustomobject]@{
        Line = $key
        TTM = $ttm
        FY2025 = $fy25[$key]
        FY2024 = $fy24[$key]
        FY2023 = $fy23[$key]
        NineMonths2026 = $nine26[$key]
        NineMonths2025 = $nine25[$key]
    }
}
$rows | Format-Table -AutoSize

$incrementalShares = $quarterOptions - $quarterTreasuryShares
if ($incrementalShares -ne ($quarterDilutedAvg - $quarterBasicAvg)) { throw 'Share reconciliation failed' }
$dilutedShareProxy = $latestBasicShares + $incrementalShares
$grossDebt = $quarterCurrentDebt + $quarterLongDebt
$ttmPretax = $fy25.PretaxIncome + $nine26.PretaxIncome - $nine25.PretaxIncome
$ttmTalcAdjusted = $ttmPretax - $fy25TalcReversalApprox + $ytd25TalcReversalApprox + $ytd26TalcCharge
$pharmaGrossMargin = (($fy25.PharmaSales - $fy25PharmaCOGS) / $fy25.PharmaSales) * [decimal]100
$medTechGrossMargin = (($fy25.MedTechSales - $fy25MedTechCOGS) / $fy25.MedTechSales) * [decimal]100
$pharmaBeforeOther = $fy25.PharmaSales - $fy25PharmaCOGS - $fy25PharmaSGandA - $fy25PharmaRAndD
$medTechBeforeOther = $fy25.MedTechSales - $fy25MedTechCOGS - $fy25MedTechSGandA - $fy25MedTechRAndD
$corporateBeforeOther = $fy25.Sales - $fy25.CostOfProducts - $fy25.SGandA - $fy25.RAndD -
    $pharmaBeforeOther - $medTechBeforeOther
$wholesalerConcentration = [decimal]0
foreach ($share in $fy25WholesalerShares) { $wholesalerConcentration += $share }
[pscustomobject]@{
    DilutedShareProxyMillions = $dilutedShareProxy
    QuarterGrossDebt = $grossDebt
    QuarterNetDebt = $grossDebt - $quarterCash - $quarterMarketableSecurities
    QuarterOtherShortTermDebtApprox = $quarterCurrentDebt - $quarterCurrentBondsApprox
    FY25Debt = $fy25Debt
    FY25NetDebt = $fy25Debt - $fy25Cash - $fy25MarketableSecurities
    FY25BondMaturities2026Through2030AndLater = $fy25BondMaturities -join ', '
    FY25PretaxExTalcReversalApprox = $fy25.PretaxIncome - $fy25TalcReversalApprox
    FY24PretaxExSpecifiedTalcChargeApprox = $fy24.PretaxIncome + $fy24TalcChargeApprox
    FY23PretaxExSpecifiedTalcChargeApprox = $fy23.PretaxIncome + $fy23TalcChargeApprox
    TTMPretaxExSpecifiedTalcMovementsApprox = $ttmTalcAdjusted
    FY25PharmaBeforeOther = $pharmaBeforeOther
    FY25MedTechBeforeOther = $medTechBeforeOther
    FY25CorporateBeforeOther = $corporateBeforeOther
    FY25PharmaGrossMarginPercent = [decimal]::Round($pharmaGrossMargin, 2)
    FY25MedTechGrossMarginPercent = [decimal]::Round($medTechGrossMargin, 2)
    FY25ThreeWholesalersPercentOfGrossRevenue = $wholesalerConcentration
    FY25OrthopaedicsPercentOfMedTech = [decimal]::Round(
        ([decimal]100 * $productSales.Orthopaedics[0] / $fy25.MedTechSales), 2)
    FY25DarzalexThirdPartyRoyaltyPercentApprox = [decimal]::Round(
        ([decimal]100 * $fy25DarzalexRoyaltyApprox / $fy25DarzalexSales), 2)
    FY25TremfyaThirdPartyRoyaltyApprox = [decimal]::Round(
        ($fy25TremfyaRoyaltyRateApprox * $fy25TremfyaSales), 2)
} | Format-List

$productRows = foreach ($product in $productSales.Keys) {
    $annual, $currentNine, $priorNine = $productSales[$product]
    [pscustomobject]@{
        Product = $product
        FY2025 = $annual
        NineMonths2026 = $currentNine
        NineMonths2025 = $priorNine
        TTM = $annual + $currentNine - $priorNine
    }
}
$productRows | Format-Table -AutoSize
