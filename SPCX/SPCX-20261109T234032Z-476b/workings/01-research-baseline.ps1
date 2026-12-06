# SPCX research-stage baseline calculations.
# All monetary inputs are USD millions unless noted. Source inputs are stated in the final research document.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

# Arithmetic sanity check required by the analytical policy.
$known = [decimal]2 + [decimal]3
if ($known -ne [decimal]5) { throw 'Decimal arithmetic sanity check failed.' }

$years = @(
    [pscustomobject]@{ Year = 2023; Revenue = [decimal]10387; OperatingIncome = [decimal]-3505; CommonNI = [decimal]-4628; Capex = [decimal]4415; DA = [decimal]2635; SBC = [decimal]679; WorkingCapitalCashSource = [decimal]2006 },
    [pscustomobject]@{ Year = 2024; Revenue = [decimal]14015; OperatingIncome = [decimal]466; CommonNI = [decimal]18; Capex = [decimal]11163; DA = [decimal]3824; SBC = [decimal]784; WorkingCapitalCashSource = [decimal]1673 },
    [pscustomobject]@{ Year = 2025; Revenue = [decimal]18674; OperatingIncome = [decimal]-2589; CommonNI = [decimal]-4937; Capex = [decimal]20737; DA = [decimal]6701; SBC = [decimal]1947; WorkingCapitalCashSource = [decimal]2089 }
)

$segments = @(
    [pscustomobject]@{ Year = 2023; Segment = 'Space'; Revenue = [decimal]3557; OperatingIncome = [decimal]-1 },
    [pscustomobject]@{ Year = 2023; Segment = 'Connectivity'; Revenue = [decimal]3869; OperatingIncome = [decimal]469 },
    [pscustomobject]@{ Year = 2023; Segment = 'Solutions and Infrastructure'; Revenue = [decimal]2961; OperatingIncome = [decimal]-3973 },
    [pscustomobject]@{ Year = 2024; Segment = 'Space'; Revenue = [decimal]3796; OperatingIncome = [decimal]21 },
    [pscustomobject]@{ Year = 2024; Segment = 'Connectivity'; Revenue = [decimal]7599; OperatingIncome = [decimal]2006 },
    [pscustomobject]@{ Year = 2024; Segment = 'Solutions and Infrastructure'; Revenue = [decimal]2620; OperatingIncome = [decimal]-1561 },
    [pscustomobject]@{ Year = 2025; Segment = 'Space'; Revenue = [decimal]4086; OperatingIncome = [decimal]-657 },
    [pscustomobject]@{ Year = 2025; Segment = 'Connectivity'; Revenue = [decimal]11387; OperatingIncome = [decimal]4423 },
    [pscustomobject]@{ Year = 2025; Segment = 'Solutions and Infrastructure'; Revenue = [decimal]3201; OperatingIncome = [decimal]-6355 }
)

$segmentTTM = @(
    [pscustomobject]@{ Segment = 'Space'; FY2025Revenue = [decimal]4086; YTD2026Revenue = [decimal]3348; YTD2025Revenue = [decimal]3277; FY2025OperatingIncome = [decimal]-657; YTD2026OperatingIncome = [decimal]-1211; YTD2025OperatingIncome = [decimal]-181 },
    [pscustomobject]@{ Segment = 'Connectivity'; FY2025Revenue = [decimal]11387; YTD2026Revenue = [decimal]12796; YTD2025Revenue = [decimal]8159; FY2025OperatingIncome = [decimal]4423; YTD2026OperatingIncome = [decimal]5211; YTD2025OperatingIncome = [decimal]3147 },
    [pscustomobject]@{ Segment = 'Solutions and Infrastructure'; FY2025Revenue = [decimal]3201; YTD2026Revenue = [decimal]10939; YTD2025Revenue = [decimal]2278; FY2025OperatingIncome = [decimal]-6355; YTD2026OperatingIncome = [decimal]-3295; YTD2025OperatingIncome = [decimal]-4182 }
)

$ttmLines = @(
    [pscustomobject]@{ Line = 'Revenue'; FY2025 = [decimal]18674; YTD2026 = [decimal]27083; YTD2025 = [decimal]13714 },
    [pscustomobject]@{ Line = 'Net income attributable to common'; FY2025 = [decimal]-4937; YTD2026 = [decimal]-1084; YTD2025 = [decimal]-2590 },
    [pscustomobject]@{ Line = 'D&A'; FY2025 = [decimal]6701; YTD2026 = [decimal]8934; YTD2025 = [decimal]4784 },
    [pscustomobject]@{ Line = 'Capex (PP&E purchases)'; FY2025 = [decimal]20737; YTD2026 = [decimal]48069; YTD2025 = [decimal]13846 },
    [pscustomobject]@{ Line = 'Working-capital investment'; FY2025 = [decimal]-2089; YTD2026 = [decimal]-375; YTD2025 = [decimal]-455 },
    [pscustomobject]@{ Line = 'SBC'; FY2025 = [decimal]1947; YTD2026 = [decimal]3833; YTD2025 = [decimal]1044 }
)

$netBorrowingFY2025 = [decimal]16055 - [decimal]6858
$netBorrowingYTD2026 = [decimal]51834 - [decimal]39845
$netBorrowingYTD2025 = [decimal]10947 - [decimal]6014
$netBorrowingTTM = $netBorrowingFY2025 + $netBorrowingYTD2026 - $netBorrowingYTD2025

Write-Output 'DECIMAL TEST'
Write-Output ("2 + 3 = {0}" -f $known)

Write-Output "`nTTM BRIDGE (FY2025 + YTD2026 - YTD2025)"
foreach ($row in $ttmLines) {
    $ttm = $row.FY2025 + $row.YTD2026 - $row.YTD2025
    Write-Output ("{0}: {1} + {2} - ({3}) = {4}" -f $row.Line, $row.FY2025, $row.YTD2026, $row.YTD2025, $ttm)
}

Write-Output "`nHISTORICAL RATIOS"
foreach ($row in $years) {
    # Working-capital investment is the negative of the operating cash-flow statement's cash source.
    $wcInvestment = -$row.WorkingCapitalCashSource
    Write-Output ("{0}: op margin={1:N3}%; common NI margin={2:N3}%; capex/revenue={3:N3}%; D&A/revenue={4:N3}%; WC investment/revenue={5:N3}%; SBC/revenue={6:N3}%" -f
        $row.Year,
        ([decimal]100 * $row.OperatingIncome / $row.Revenue),
        ([decimal]100 * $row.CommonNI / $row.Revenue),
        ([decimal]100 * $row.Capex / $row.Revenue),
        ([decimal]100 * $row.DA / $row.Revenue),
        ([decimal]100 * $wcInvestment / $row.Revenue),
        ([decimal]100 * $row.SBC / $row.Revenue))
}

Write-Output "`nSEGMENT OPERATING MARGINS"
foreach ($row in $segments) {
    Write-Output ("{0} {1}: {2:N3}%" -f $row.Year, $row.Segment, ([decimal]100 * $row.OperatingIncome / $row.Revenue))
}

Write-Output "`nTTM SEGMENT RESULTS"
foreach ($row in $segmentTTM) {
    $revenue = $row.FY2025Revenue + $row.YTD2026Revenue - $row.YTD2025Revenue
    $operatingIncome = $row.FY2025OperatingIncome + $row.YTD2026OperatingIncome - $row.YTD2025OperatingIncome
    Write-Output ("{0}: revenue={1}; operating income={2}; margin={3:N3}%" -f $row.Segment, $revenue, $operatingIncome, ([decimal]100 * $operatingIncome / $revenue))
}

Write-Output "`nQ3 CONNECTIVITY UNIT-ECONOMIC CHECKS"
$q3ConnectivityRevenue = [decimal]5248
$q3ConnectivityCostOfRevenue = [decimal]2368
$q3ConnectivityGrossMargin = [decimal]100 * ($q3ConnectivityRevenue - $q3ConnectivityCostOfRevenue) / $q3ConnectivityRevenue
$starlinkConsumerSubscribersMillions = [decimal]13.6
$starlinkConsumerARPU = [decimal]69
$annualizedConsumerServiceRevenue = $starlinkConsumerSubscribersMillions * $starlinkConsumerARPU * [decimal]12
Write-Output ("Connectivity gross margin: (5,248 - 2,368) / 5,248 = {0:N3}%" -f $q3ConnectivityGrossMargin)
Write-Output ("Annualized consumer service revenue at 13.6m subscribers and 69 monthly ARPU = {0:N1} million" -f $annualizedConsumerServiceRevenue)

Write-Output "`nNET BORROWING AND UNNORMALIZED OWNER-CASH-FLOW CHECK"
Write-Output ("Cash debt net borrowing: {0} + {1} - ({2}) = {3}" -f $netBorrowingFY2025, $netBorrowingYTD2026, $netBorrowingYTD2025, $netBorrowingTTM)
$ttmNI = [decimal]-4937 + [decimal]-1084 - [decimal]-2590
$ttmDA = [decimal]6701 + [decimal]8934 - [decimal]4784
$ttmCapex = [decimal]20737 + [decimal]48069 - [decimal]13846
$ttmWCInvestment = [decimal]-2089 + [decimal]-375 - [decimal]-455
$unnormalizedOwnerCashFlow = $ttmNI + $ttmDA - $ttmCapex - $ttmWCInvestment + $netBorrowingTTM
Write-Output ("Unnormalized OCF before other reinvestment: {0} + {1} - {2} - ({3}) + {4} = {5}" -f $ttmNI, $ttmDA, $ttmCapex, $ttmWCInvestment, $netBorrowingTTM, $unnormalizedOwnerCashFlow)
$ttmPurchasedIntangibles = [decimal]866
$unnormalizedOwnerCashFlowAfterOtherReinvestment = $unnormalizedOwnerCashFlow - $ttmPurchasedIntangibles
Write-Output ("After identified purchased intangibles: {0} - {1} = {2}" -f $unnormalizedOwnerCashFlow, $ttmPurchasedIntangibles, $unnormalizedOwnerCashFlowAfterOtherReinvestment)

Write-Output "`nBALANCE-SHEET CHECKS"
$cashAndCurrentSecurities = [decimal]51294 + [decimal]38561
$minimumOperatingCash = [decimal]25000
$excessCashAndCurrentSecurities = $cashAndCurrentSecurities - $minimumOperatingCash
$separatelyIdentifiedAssets = $excessCashAndCurrentSecurities + [decimal]1573 + [decimal]653 + [decimal]297
Write-Output ("Cash + current marketable securities: 51,294 + 38,561 = {0}" -f $cashAndCurrentSecurities)
Write-Output ("Excess over 25,000 operating minimum: {0}" -f $excessCashAndCurrentSecurities)
Write-Output ("Excess plus Bitcoin 1,573, unconsolidated investments 653, and long-term securities 297: {0}" -f $separatelyIdentifiedAssets)
$debtPrincipal = [decimal]38006
$financeLeaseLiability = [decimal]983
Write-Output ("Debt principal + finance leases: 38,006 + 983 = {0}" -f ($debtPrincipal + $financeLeaseLiability))

Write-Output "`nSHARE COUNT CHECK"
$classA = [decimal]8246541218
$classB = [decimal]5334522491
$awards = [decimal]650000000
$basicOutstanding = $classA + $classB
$fullyDiluted = $basicOutstanding + $awards
Write-Output ("Basic outstanding: {0} + {1} = {2}" -f $classA, $classB, $basicOutstanding)
Write-Output ("Conservative fully diluted before unmet performance awards: {0} + {1} = {2}" -f $basicOutstanding, $awards, $fullyDiluted)

Write-Output "`nONE-OFF ROLL-FORWARD CHECKS"
$ttmImpairment = [decimal]38 + [decimal]0 - [decimal]29
$ttmRestructuring = [decimal]487 + [decimal]-6 - [decimal]472
$ttmBitcoinLoss = [decimal]112 + [decimal]64 - [decimal]-389
Write-Output ("TTM impairment: 38 + 0 - 29 = {0}" -f $ttmImpairment)
Write-Output ("TTM restructuring: 487 + (-6) - 472 = {0}" -f $ttmRestructuring)
Write-Output ("TTM Bitcoin unrealized loss: 112 + 64 - (-389) = {0}" -f $ttmBitcoinLoss)

Write-Output "`nINDUSTRY AND ACQUISITION CHECKS"
$faaLicensedShare = [decimal]100 * [decimal]118 / [decimal]142
$cursorConsideration = [decimal]42474
$cursorGoodwill = [decimal]36646
$cursorIdentifiables = [decimal]5300
$cursorResidual = $cursorConsideration - $cursorGoodwill - $cursorIdentifiables
Write-Output ("SpaceX share of FY2024 FAA-licensed launches: 118 / 142 = {0:N3}%" -f $faaLicensedShare)
Write-Output ("Cursor consideration less goodwill and disclosed intangibles: 42,474 - 36,646 - 5,300 = {0} million" -f $cursorResidual)
