# AMD research-stage baseline and TTM bridge.
# Units are USD millions except per-share data and share counts, which are millions.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

# Fiscal 2025 (year ended December 27, 2025)
$fy25 = @{
    Revenue             = [decimal]34639
    OperatingIncome     = [decimal]3694
    NetIncome           = [decimal]4335
    DepAmortPPE         = [decimal]750
    AcqIntangAmort      = [decimal]2254
    CapexContinuing     = [decimal]974
    StockComp           = [decimal]1638
    ResearchDevelopment = [decimal]8091
    Acquisitions        = [decimal]1760
    LongTermInvestments = [decimal]502
    AccountsReceivable  = [decimal]-121
    Inventory           = [decimal]-2189
    PrepaidsOtherAssets = [decimal]-11
    AccountsPayable     = [decimal]410
    AccruedOtherLiab    = [decimal]-467
    CFOContinuing       = [decimal]6493
    DiscontinuedNetIncome = [decimal]66
    LongTermInvestmentGain = [decimal]341
    CustomerWarrantCharge = [decimal]0
}

# Nine months ended September 26, 2026
$m9_26 = @{
    Revenue             = [decimal]35166
    OperatingIncome     = [decimal]6298
    NetIncome           = [decimal]6108
    DepAmortPPE         = [decimal]666
    AcqIntangAmort      = [decimal]1629
    CapexContinuing     = [decimal]1845
    StockComp           = [decimal]1513
    ResearchDevelopment = [decimal]7728
    Acquisitions        = [decimal]129
    LongTermInvestments = [decimal]1082
    AccountsReceivable  = [decimal]-2894
    Inventory           = [decimal]-3543
    PrepaidsOtherAssets = [decimal]-2061
    AccountsPayable     = [decimal]4483
    AccruedOtherLiab    = [decimal]384
    CFOContinuing       = [decimal]6523
    DiscontinuedNetIncome = [decimal]3
    LongTermInvestmentGain = [decimal]616
    CustomerWarrantCharge = [decimal]1179
}

# Nine months ended September 27, 2025
$m9_25 = @{
    Revenue             = [decimal]24369
    OperatingIncome     = [decimal]1942
    NetIncome           = [decimal]2824
    DepAmortPPE         = [decimal]556
    AcqIntangAmort      = [decimal]1697
    CapexContinuing     = [decimal]752
    StockComp           = [decimal]1152
    ResearchDevelopment = [decimal]5761
    Acquisitions        = [decimal]1716
    LongTermInvestments = [decimal]432
    AccountsReceivable  = [decimal]-7
    Inventory           = [decimal]-1579
    PrepaidsOtherAssets = [decimal]-259
    AccountsPayable     = [decimal]998
    AccruedOtherLiab    = [decimal]-998
    CFOContinuing       = [decimal]4189
    DiscontinuedNetIncome = [decimal]175
    LongTermInvestmentGain = [decimal]61
    CustomerWarrantCharge = [decimal]0
}

$quarterEndLiquidity = @{
    CashAndEquivalents = [decimal]7404
    ShortTermInvestments = [decimal]8372
    DebtPrincipal = [decimal]7125
}

# Annual cash-flow working-capital components for comparison.
$workingCapitalCashFlow = @{
    FY2025 = @([decimal]-121, [decimal]-2189, [decimal]-11, [decimal]410, [decimal]-467)
    FY2024 = @([decimal]-1865, [decimal]-1458, [decimal]339, [decimal]3, [decimal]883)
    FY2023 = @([decimal]-1339, [decimal]-580, [decimal]-390, [decimal]-519, [decimal]-221)
}

# Share-count updates after the Q3 filing date.
$shares = @{
    OutstandingOct28        = [decimal]1640.087251
    OutstandingNov18        = [decimal]1656.317509
    Q3WeightedDiluted       = [decimal]1661
    WorldLabsIssued         = [decimal]14.978322
    TaalasCommonIssued      = [decimal]0.016627
    TaalasExchangeable      = [decimal]0.466267
    TaalasContingentCommon  = [decimal]0.568128
    TaalasContingentExch    = [decimal]0.904980
    CustomerWarrantsMaximum = [decimal]320
}

$segments = @{
    DataCenter = @{
        RevenueFY25 = [decimal]16635; Revenue9M26 = [decimal]21039; Revenue9M25 = [decimal]11255
        OpIncomeFY25 = [decimal]3603; OpIncome9M26 = [decimal]6584; OpIncome9M25 = [decimal]1851
    }
    ClientGaming = @{
        RevenueFY25 = [decimal]14550; Revenue9M26 = [decimal]11168; Revenue9M25 = [decimal]10610
        OpIncomeFY25 = [decimal]2855; OpIncome9M26 = [decimal]1730; OpIncome9M25 = [decimal]2130
    }
    Embedded = @{
        RevenueFY25 = [decimal]3454; Revenue9M26 = [decimal]2959; Revenue9M25 = [decimal]2504
        OpIncomeFY25 = [decimal]1243; OpIncome9M26 = [decimal]1177; OpIncome9M25 = [decimal]886
    }
    AllOther = @{
        RevenueFY25 = [decimal]0; Revenue9M26 = [decimal]0; Revenue9M25 = [decimal]0
        OpIncomeFY25 = [decimal]-4007; OpIncome9M26 = [decimal]-3193; OpIncome9M25 = [decimal]-2925
    }
}

function Get-Ttm([string]$Line) {
    return [decimal]$fy25[$Line] + [decimal]$m9_26[$Line] - [decimal]$m9_25[$Line]
}

function Get-WorkingCapitalInvestment([hashtable]$Period) {
    # Cash-flow-statement signs: asset increases are negative and liability increases are positive.
    # Reported investment is the negative of their sum, so an outflow is a positive investment.
    $cashImpact = [decimal]$Period.AccountsReceivable + [decimal]$Period.Inventory +
        [decimal]$Period.PrepaidsOtherAssets + [decimal]$Period.AccountsPayable +
        [decimal]$Period.AccruedOtherLiab
    return -$cashImpact
}

# Small known calculation required before relying on the bridge convention.
$known = [decimal]100 + [decimal]50 - [decimal]20
if ($known -ne [decimal]130) { throw 'Known bridge check failed.' }
Write-Output "Known bridge check: 100 + 50 - 20 = $known (expected 130)"

$ttmWorkingCapital = (Get-WorkingCapitalInvestment $fy25) +
    (Get-WorkingCapitalInvestment $m9_26) -
    (Get-WorkingCapitalInvestment $m9_25)

$ttmDepAmortPPE = Get-Ttm 'DepAmortPPE'
$ttmAcqIntangAmort = Get-Ttm 'AcqIntangAmort'
$ttmTotalDA = $ttmDepAmortPPE + $ttmAcqIntangAmort
$ttmCFO = Get-Ttm 'CFOContinuing'
$ttmCapex = Get-Ttm 'CapexContinuing'
$ttmDiscontinuedNetIncome = Get-Ttm 'DiscontinuedNetIncome'
$ttmContinuingNetIncome = (Get-Ttm 'NetIncome') - $ttmDiscontinuedNetIncome
$ttmInvestmentGain = Get-Ttm 'LongTermInvestmentGain'
$ttmWarrantCharge = Get-Ttm 'CustomerWarrantCharge'
$ttmReportedOperatingIncome = Get-Ttm 'OperatingIncome'
$ttmExportControlRecovery = [decimal]360

Write-Output ''
Write-Output 'TTM bridge through September 26, 2026 (USD millions)'
[pscustomobject]@{
    Revenue                         = Get-Ttm 'Revenue'
    OperatingIncome                 = Get-Ttm 'OperatingIncome'
    NetIncome                       = Get-Ttm 'NetIncome'
    NetIncomeContinuingOperations   = $ttmContinuingNetIncome
    NetIncomeDiscontinuedOperations = $ttmDiscontinuedNetIncome
    DepreciationAndPPEAmortization  = $ttmDepAmortPPE
    AcquisitionIntangibleAmort      = $ttmAcqIntangAmort
    TotalDepreciationAndAmortization = $ttmTotalDA
    CapexContinuingOperations       = $ttmCapex
    WorkingCapitalInvestment        = $ttmWorkingCapital
    StockBasedCompensation          = Get-Ttm 'StockComp'
    ResearchAndDevelopmentExpense   = Get-Ttm 'ResearchDevelopment'
    AcquisitionsNetOfCashAcquired   = Get-Ttm 'Acquisitions'
    PurchasesLongTermInvestments    = Get-Ttm 'LongTermInvestments'
    CFOContinuingOperations         = $ttmCFO
    FCFBeforeAcquisitions           = $ttmCFO - $ttmCapex
    LongTermInvestmentGains         = $ttmInvestmentGain
    CustomerWarrantRemeasurementCharge = $ttmWarrantCharge
    OperatingIncomeExcludingQ4ExportRecovery = $ttmReportedOperatingIncome - $ttmExportControlRecovery
} | Format-List

Write-Output 'Annual continuing-operations free cash flow before acquisitions (USD millions)'
[pscustomobject]@{ FY2025 = $fy25.CFOContinuing - $fy25.CapexContinuing; FY2024 = [decimal]3041 - [decimal]636; FY2023 = [decimal]1667 - [decimal]546 } | Format-List

Write-Output 'Quarter-end liquidity (September 26, 2026; USD millions)'
[pscustomobject]@{
    CashAndShortTermInvestments = $quarterEndLiquidity.CashAndEquivalents + $quarterEndLiquidity.ShortTermInvestments
    DebtPrincipal = $quarterEndLiquidity.DebtPrincipal
    NetCash = $quarterEndLiquidity.CashAndEquivalents + $quarterEndLiquidity.ShortTermInvestments - $quarterEndLiquidity.DebtPrincipal
} | Format-List

Write-Output 'Working-capital investment by year (USD millions; positive = cash invested)'
foreach ($year in @('FY2025', 'FY2024', 'FY2023')) {
    $cashImpact = [decimal]0
    foreach ($item in $workingCapitalCashFlow[$year]) { $cashImpact += [decimal]$item }
    [pscustomobject]@{ Period = $year; WorkingCapitalInvestment = -$cashImpact }
}

Write-Output ''
Write-Output 'TTM segment bridge through September 26, 2026 (USD millions)'
foreach ($segmentName in @('DataCenter', 'ClientGaming', 'Embedded', 'AllOther')) {
    $segment = $segments[$segmentName]
    $revenue = [decimal]$segment.RevenueFY25 + [decimal]$segment.Revenue9M26 - [decimal]$segment.Revenue9M25
    $opIncome = [decimal]$segment.OpIncomeFY25 + [decimal]$segment.OpIncome9M26 - [decimal]$segment.OpIncome9M25
    $margin = if ($revenue -ne [decimal]0) { ($opIncome / $revenue) * [decimal]100 } else { $null }
    $fy25Margin = if ([decimal]$segment.RevenueFY25 -ne [decimal]0) {
        ([decimal]$segment.OpIncomeFY25 / [decimal]$segment.RevenueFY25) * [decimal]100
    } else { $null }
    $marginText = if ($null -eq $margin) { 'n/a' } else { $margin.ToString('0.0') }
    $fy25MarginText = if ($null -eq $fy25Margin) { 'n/a' } else { $fy25Margin.ToString('0.0') }
    Write-Output ("{0}: TTM revenue={1}; TTM operating income={2}; TTM operating margin={3}%; FY2025 operating margin={4}%" -f `
        $segmentName, $revenue, $opIncome, $marginText, $fy25MarginText)
}

$proFormaLegalOutstandingFromOct28 = $shares.OutstandingOct28 + $shares.WorldLabsIssued + $shares.TaalasCommonIssued
$economicBeforeWarrants = $shares.OutstandingNov18 + $shares.TaalasExchangeable +
    $shares.TaalasContingentCommon + $shares.TaalasContingentExch
$maximumAfterCustomerWarrants = $economicBeforeWarrants + $shares.CustomerWarrantsMaximum

Write-Output ''
Write-Output 'Share-count bridge (millions)'
[pscustomobject]@{
    ReportedOutstandingOct28       = $shares.OutstandingOct28
    Q3WeightedAverageDiluted       = $shares.Q3WeightedDiluted
    Oct28ProFormaFromKnownDealShares = $proFormaLegalOutstandingFromOct28
    ReportedOutstandingNov18       = $shares.OutstandingNov18
    EconomicBeforeCustomerWarrants = $economicBeforeWarrants
    MaximumAfterCustomerWarrants   = $maximumAfterCustomerWarrants
    CustomerWarrantDilutionPctOfReportedNov18 =
        ($shares.CustomerWarrantsMaximum / $shares.OutstandingNov18) * [decimal]100
} | Format-List
