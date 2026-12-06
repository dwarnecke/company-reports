$ErrorActionPreference = 'Stop'

# Inputs are USD millions unless indicated. Source keys match 01-research.md.
# A and Q: statements, supplemental cash flows, segment note and unearned revenue note.
# H: FY2022 Form 10-K statements and Note 4. H23: FY2023 Form 10-K Note 1.
$periods = @('2020', '2021', '2022', '2023', '2024', '2025', '9M25', '9M26', 'TTM')
$inputs = [ordered]@{
    Revenue =                  @(386064, 469822, 513983, 574785, 637959, 716924, 503538, 584069)
    OperatingIncome =          @(22899,   24879,  12248,  36852,  68593,  79975,  54998,  79389)
    NetIncome =                 @(21331,   33364,  -2722,  30425,  59248,  77670,  56478, 113587)
    CashFlowDAAndOther =        @(25180,   34433,  41921,  48663,  52795,  65756,  46285,  59882)
    PPEDepreciation =           @($null,   $null,  $null,  30225,  32067,  41860,  29747,  41845)
    StockCompensation =         @(9208,    12757,  19621,  24023,  22011,  19467,  15070,  15476)
    GrossCashCapex =            @(40140,   61053,  63645,  52729,  82999, 131819,  92297, 175670)
    PPEProceedsAndIncentives =  @(5096,     5657,   5324,   4596,   5341,   3499,   2446,   3482)
    InventoryCashEffect =       @(-2849,   -9487,  -2592,   1449,  -1884,  -3002,  -6103,  -4712)
    ReceivablesCashEffect =     @(-8169,  -18163, -21897,  -8348,  -3249,  -7333,  -1855, -16081)
    OtherAssetsCashEffect =     @($null,   $null,  $null, -12265, -14483, -15632, -10412, -13165)
    PayablesCashEffect =        @(17480,    3602,   2945,   5473,   2972,  11231,    166,   2207)
    AccruedCashEffect =         @(5754,     2123,  -1558,  -2428,  -2904,  -5019, -11012, -13911)
    UnearnedRevenueCashEffect = @(1265,     2314,   2216,   4578,   4007,   -214,    -23,   3355)
    OperatingCashFlow =         @(66064,   46327,  46752,  84946, 115877, 139514,  85055, 113841)
    AcquisitionsInvestments =   @(2325,     1985,   8316,   5839,   7082,   3841,   2438,  63753)
    PPEFinanceLeaseAdditions =  @(11588,    7061,    675,    642,    854,   2911,   1968,   3600)
    IncreaseInPPEUnpaid =       @($null,   $null,  $null,  -1414,   7039,  10155,   4849,  21473)
    ReportedNetPPEAdditions =   @($null,   $null,  $null,  48344,  85752, 142352,  97095, 196910)
    VideoAndMusicExpense =      @($null,   $null,  16600,  18900,  20400,  22400,  15700,  18800)
    CashIncomeTaxes =           @($null,   $null,  $null,  11179,  12308,   8295,   6774,   5293)
    OtherNonOperatingIncome =   @(2371,    14633, -16806,    938,  -2250,  15229,  14052,  68359)
}
$segmentInputs = [ordered]@{
    NorthAmerica = @{
        Sales = @(352828, 387497, 426305, 299222, 333172)
        OperatingIncome = @(14877, 24967, 29619, 18147, 26113)
    }
    International = @{
        Sales = @(131200, 142906, 161894, 111170, 125094)
        OperatingIncome = @(-2656, 3792, 4750, 3710, 4721)
    }
    AWS = @{
        Sales = @(90757, 107556, 128725, 93146, 125803)
        OperatingIncome = @(24631, 39834, 45606, 33141, 48555)
    }
}
$categoryInputs = [ordered]@{
    OnlineStores       = @(231872, 247029, 269287, 186299, 203156)
    PhysicalStores     = @( 20030,  21215,  22561,  16706,  17289)
    SellerServices     = @(140053, 156146, 172162, 119346, 134850)
    Advertising        = @( 46906,  56214,  68635,  47318,  56689)
    Subscriptions      = @( 40209,  44374,  49619,  36497,  41163)
    AWS                = @( 90757, 107556, 128725,  93146, 125803)
    Other              = @(  4958,   5425,   5935,   4226,   5119)
}
# Q cover and basic/diluted income statement counts. Shares and RSUs are millions.
[decimal]$latestBasicShares = '10813.138306'
[decimal]$quarterlyBasicShares = 10797
[decimal]$quarterlyDilutedShares = 10929
[decimal]$grossRSUs = '223.3'
# Q balance sheet and Notes 3 to 5. Facility obligations include a rounded noncurrent figure.
[decimal]$cash = 55783
[decimal]$marketableSecurities = 58443
[decimal]$notesAndTermDebtCurrent = 6827
[decimal]$notesAndTermDebtNoncurrent = 173125
[decimal]$otherShortTermDebt = 380
[decimal]$commercialPaper = 0
[decimal]$financeLeasePV = 14495
[decimal]$financingObligationsCurrent = 426
[decimal]$financingObligationsNoncurrent = 9300
[decimal]$awsPPEAdditionsFY25 = 96496
[decimal]$awsPPEAdditions9M25 = 64808
[decimal]$awsPPEAdditions9M26 = 147236
[decimal]$ftcCharge = 2500
[decimal]$reportedQ3OperatingIncome25 = 17422
[decimal]$reportedQ3OperatingIncome26 = 28076
[decimal]$q3Shipping25 = 25384
[decimal]$q3Shipping26 = 28295
[decimal]$q3PaidUnitsGrowthPercent = 12
[decimal]$anthropicPreferred = 92500
[decimal]$anthropicConvertibleNotes = 146200
[decimal]$openAIPreferred = 50000
[decimal]$openAIInvestment9M26 = 50000
[decimal]$anthropicInvestment9M26 = 10000

function Get-TrailingValue {
    param([decimal]$FiscalYear, [decimal]$PriorNineMonths, [decimal]$CurrentNineMonths)
    $FiscalYear - $PriorNineMonths + $CurrentNineMonths
}

if ((Get-TrailingValue 100 70 90) -ne 120) {
    throw 'Known trailing-twelve-month calculation failed.'
}

$flows = @{}
foreach ($line in $inputs.Keys) {
    $amounts = $inputs[$line]
    $trailing = Get-TrailingValue $amounts[5] $amounts[6] $amounts[7]
    $flows[$line] = @($amounts) + @($trailing)
}

$baseline = for ($i = 0; $i -lt $periods.Count; $i++) {
    $cashCapex = [decimal]$flows.GrossCashCapex[$i] - [decimal]$flows.PPEProceedsAndIncentives[$i]
    $narrowWorkingCapital = -(
        [decimal]$flows.InventoryCashEffect[$i] + [decimal]$flows.ReceivablesCashEffect[$i] +
        [decimal]$flows.PayablesCashEffect[$i] + [decimal]$flows.AccruedCashEffect[$i] +
        [decimal]$flows.UnearnedRevenueCashEffect[$i]
    )
    $wideOperatingInvestment = $null
    if ($i -ge 3) {
        $wideOperatingInvestment = $narrowWorkingCapital - [decimal]$flows.OtherAssetsCashEffect[$i]
    }
    [pscustomobject][ordered]@{
        Period = $periods[$i]
        Revenue = $flows.Revenue[$i]
        EBIT = $flows.OperatingIncome[$i]
        NetIncome = $flows.NetIncome[$i]
        DAAndOther = $flows.CashFlowDAAndOther[$i]
        PPEDepreciation = $flows.PPEDepreciation[$i]
        SBC = $flows.StockCompensation[$i]
        GrossCapex = $flows.GrossCashCapex[$i]
        CapexProceeds = $flows.PPEProceedsAndIncentives[$i]
        NetCashCapex = $cashCapex
        WorkingCapital = $narrowWorkingCapital
        OperatingInvestmentIncludingOtherAssets = $wideOperatingInvestment
        OperatingCashFlow = $flows.OperatingCashFlow[$i]
        CompanyFCF = [decimal]$flows.OperatingCashFlow[$i] - $cashCapex
        AcquisitionsInvestments = $flows.AcquisitionsInvestments[$i]
        FinanceLeasePPE = $flows.PPEFinanceLeaseAdditions[$i]
        IncreaseInPPEUnpaid = $flows.IncreaseInPPEUnpaid[$i]
        NetPPEAdditions = $flows.ReportedNetPPEAdditions[$i]
        VideoMusicExpense = $flows.VideoAndMusicExpense[$i]
        CashIncomeTaxes = $flows.CashIncomeTaxes[$i]
        OtherNonOperatingIncome = $flows.OtherNonOperatingIncome[$i]
    }
}

if ($baseline[-1].CompanyFCF -ne -42357 -or $baseline[-1].NetIncome -ne 134779) {
    throw 'Trailing cash flow or net income failed the 10-Q cross-check.'
}

$segments = foreach ($segment in $segmentInputs.Keys) {
    $sales = $segmentInputs[$segment].Sales
    $income = $segmentInputs[$segment].OperatingIncome
    $trailingSales = Get-TrailingValue $sales[2] $sales[3] $sales[4]
    $trailingIncome = Get-TrailingValue $income[2] $income[3] $income[4]
    [pscustomobject][ordered]@{
        Segment = $segment
        Sales2024 = $sales[1]
        Sales2025 = $sales[2]
        EBIT2024 = $income[1]
        EBIT2025 = $income[2]
        SalesTTM = $trailingSales
        EBITTTM = $trailingIncome
        MarginFY25 = [decimal]100 * $income[2] / $sales[2]
        Margin9M25 = [decimal]100 * $income[3] / $sales[3]
        Margin9M26 = [decimal]100 * $income[4] / $sales[4]
        MarginTTM = [decimal]100 * $trailingIncome / $trailingSales
    }
}

$streams = foreach ($category in $categoryInputs.Keys) {
    $sales = $categoryInputs[$category]
    [pscustomobject][ordered]@{
        Category = $category
        Sales2023 = $sales[0]
        Sales2024 = $sales[1]
        Sales2025 = $sales[2]
        SalesTTM = Get-TrailingValue $sales[2] $sales[3] $sales[4]
        GrowthFY25 = [decimal]100 * ([decimal]$sales[2] / $sales[1] - 1)
        Growth9M26 = [decimal]100 * ([decimal]$sales[4] / $sales[3] - 1)
    }
}

[decimal]$trailingSegmentSales = 0
[decimal]$trailingSegmentIncome = 0
foreach ($segment in $segments) {
    $trailingSegmentSales += $segment.SalesTTM
    $trailingSegmentIncome += $segment.EBITTTM
}
if ($trailingSegmentSales -ne $baseline[-1].Revenue -or $trailingSegmentIncome -ne $baseline[-1].EBIT) {
    throw 'Segments failed the trailing consolidation check.'
}

$plainDebt = $notesAndTermDebtCurrent + $notesAndTermDebtNoncurrent + $otherShortTermDebt + $commercialPaper
$cashAndMarketable = $cash + $marketableSecurities
$awsTTMAdditions = Get-TrailingValue $awsPPEAdditionsFY25 $awsPPEAdditions9M25 $awsPPEAdditions9M26

$baseline | ConvertTo-Csv -NoTypeInformation
$segments | ConvertTo-Csv -NoTypeInformation
$streams | ConvertTo-Csv -NoTypeInformation
[pscustomobject][ordered]@{
    DilutedShareProxyMillions = $latestBasicShares + ($quarterlyDilutedShares - $quarterlyBasicShares)
    GrossRSUSensitivitySharesMillions = $latestBasicShares + $grossRSUs
    CashAndMarketable = $cashAndMarketable
    BorrowingsCarryingValue = $plainDebt
    BorrowingsLessCashAndMarketable = $plainDebt - $cashAndMarketable
    BorrowingsPlusFinanceLeasesAndFinancingObligations = (
        $plainDebt + $financeLeasePV + $financingObligationsCurrent + $financingObligationsNoncurrent
    )
    AIInvestmentsCarryingValue = $anthropicPreferred + $anthropicConvertibleNotes + $openAIPreferred
    RemainingTTMAcquisitionsInvestmentsCashOutflow = (
        [decimal]$baseline[-1].AcquisitionsInvestments - $openAIInvestment9M26 - $anthropicInvestment9M26
    )
    AWSTTMPPEAdditions = $awsTTMAdditions
    AWSShareOfTTMPPEAdditionsPercent = [decimal]100 * $awsTTMAdditions / $baseline[-1].NetPPEAdditions
    CompanyMarginTTMPercent = [decimal]100 * $baseline[-1].EBIT / $baseline[-1].Revenue
    AWSShareOfTTMEBITPercent = [decimal]100 * $segments[2].EBITTTM / $baseline[-1].EBIT
    FY25OperatingIncomeExPrimeSettlement = [decimal]$flows.OperatingIncome[5] + $ftcCharge
    Q3OperatingIncomeIncreaseExPrimeSettlement = (
        $reportedQ3OperatingIncome26 - ($reportedQ3OperatingIncome25 + $ftcCharge)
    )
    Q3ShippingCostPerPaidUnitProxyChangePercent = (
        [decimal]100 * ($q3Shipping26 / $q3Shipping25 / (1 + $q3PaidUnitsGrowthPercent / [decimal]100) - 1)
    )
} | Format-List
