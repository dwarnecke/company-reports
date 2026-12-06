$ErrorActionPreference = 'Stop'

# Source columns are FY26, FY25, FY24, Q1 FY27, Q1 FY26. Amounts are USD millions.
# Inputs come from Intuit's FY26 10-K and Q1 FY27 10-Q, including the cash-flow statements.
$reported = [ordered]@{
    Revenue                 = [decimal[]](21448, 18831, 16285, 4354, 3885)
    OperatingIncome         = [decimal[]](5884, 4923, 3630, 868, 534)
    NetIncome               = [decimal[]](4566, 3869, 2963, 695, 446)
    Depreciation            = [decimal[]](187, 172, 159, 47, 44)
    AcquiredAmortization    = [decimal[]](659, 637, 630, 165, 165)
    PropertyAndEquipment    = [decimal[]](175, 84, 191, 75, 38)
    InternalUseSoftware     = @( [decimal]46, [decimal]40, [decimal]59, $null, $null )
    ShareBasedCompensation  = [decimal[]](2056, 1968, 1940, 495, 543)
    Restructuring           = [decimal[]](293, 15, 223, 11, 0)
    ResearchAndDevelopment  = [decimal[]](3376, 2928, 2754, 788, 843)
    OperatingCashFlow       = [decimal[]](8838, 6207, 4884, 1062, 637)
    OperatingAssetLiabCash  = [decimal[]](-4, -206, -429, -349, -636)
    TaxReceivableCash       = [decimal[]](-74, 27, -48, 92, 19)
    OperatingLeaseLiabCash  = [decimal[]](-93, -77, -71, -35, -23)
    CashAcquisitions        = [decimal[]](0, 184, 83, 126, 0)
    LoanOriginations        = [decimal[]](6755, 3992, 2538, 1798, 1297)
    LoanSales               = [decimal[]](2210, 562, 234, 781, 213)
    LoanRepayments          = [decimal[]](4253, 2706, 2068, 1048, 876)
    CreditLossProvision     = [decimal[]](237, 134, 118, 64, 40)
    DeferredTaxCashFlowAdj  = [decimal[]](1279, -435, -554, 52, 58)
    CashShareRepurchases    = [decimal[]](5412, 2772, 1988, 1472, 854)
    CashDividendsAndRights  = [decimal[]](1347, 1189, 1034, 378, 341)
}

# November 19 Intuit Fact Sheet, FY26, FY25, Q1 FY27, Q1 FY26 in the current segment presentation.
$segments = [ordered]@{
    GlobalBusinessRevenue   = [decimal[]](11592, 9790, 3083, 2674)
    ConsumerRevenue         = [decimal[]](8584, 7754, 958, 894)
    MailchimpRevenue        = [decimal[]](1272, 1287, 313, 317)
    GlobalBusinessIncome    = [decimal[]](8928, 7553, 2353, 2105)
    ConsumerIncome          = [decimal[]](6308, 5760, 628, 584)
    MailchimpIncome         = [decimal[]](604, 548, 202, 139)
}
$notesPrincipal = [decimal]6000
$securedPrincipal = [decimal]970
$debtIssuanceCosts = [decimal]48
$fiscalPrincipal = [decimal[]](500, 400, 1100, 720, 750, 3500)
$corporateCash = [decimal]4042
$corporateCurrentInvestments = [decimal]1279
$basicSharesNov23 = [decimal]263469358 / [decimal]1000000
$q1WeightedBasicShares = [decimal]267
$q1WeightedDilutedShares = [decimal]268
$annualTurboTaxRevenue = [decimal[]](5296, 4933)
$annualTurboTaxUSUnits = [decimal[]](39.0, 39.9)
$annualTurboTaxLiveMix = [decimal]0.53
$irsReturns = [decimal]163.359
$investmentGains = [decimal[]](180, -40, 119, 34) # FY26, FY25, Q1 FY27, Q1 FY26; net gains/(losses)

function Get-TrailingValue([decimal]$Annual, [decimal]$CurrentQuarter, [decimal]$PriorQuarter) {
    $Annual + $CurrentQuarter - $PriorQuarter
}

if ((Get-TrailingValue 100 30 20) -ne [decimal]110) {
    throw 'Decimal roll-forward check failed.'
}
Write-Output 'Decimal roll-forward check: 100 + 30 - 20 = 110.'

$results = foreach ($line in $reported.Keys) {
    $values = $reported[$line]
    $trailing = if ($null -ne $values[3] -and $null -ne $values[4]) {
        Get-TrailingValue $values[0] $values[3] $values[4]
    } else { 'Undisclosed' }
    [pscustomobject]@{ Line = $line; TTM = $trailing; FY26 = $values[0]; FY25 = $values[1]; FY24 = $values[2]; Q1FY27 = $values[3]; Q1FY26 = $values[4] }
}
$results | Format-Table -AutoSize

$derived = foreach ($index in 0..4) {
    $totalCapex = $null
    if ($null -ne $reported.InternalUseSoftware[$index]) {
        $totalCapex = $reported.PropertyAndEquipment[$index] + $reported.InternalUseSoftware[$index]
    }
    [pscustomobject]@{
        Period                 = @('FY26', 'FY25', 'FY24', 'Q1FY27', 'Q1FY26')[$index]
        DA                     = $reported.Depreciation[$index] + $reported.AcquiredAmortization[$index]
        GrossWcInvestment      = -$reported.OperatingAssetLiabCash[$index]
        OperatingWcInvestment  = -($reported.OperatingAssetLiabCash[$index] - $reported.TaxReceivableCash[$index] - $reported.OperatingLeaseLiabCash[$index])
        TotalCapex             = $totalCapex
        LoanCashInvestment     = $reported.LoanOriginations[$index] - $reported.LoanSales[$index] - $reported.LoanRepayments[$index]
        EbitBeforeRestructuring = $reported.OperatingIncome[$index] + $reported.Restructuring[$index]
    }
}
$derived | Format-Table -AutoSize
foreach ($line in @('DA', 'GrossWcInvestment', 'OperatingWcInvestment', 'LoanCashInvestment', 'EbitBeforeRestructuring')) {
    $trailing = Get-TrailingValue $derived[0].$line $derived[3].$line $derived[4].$line
    Write-Output "TTM $line = $trailing"
}

$segmentRows = foreach ($line in $segments.Keys) {
    $values = $segments[$line]
    [pscustomobject]@{ Line = $line; TTM = Get-TrailingValue $values[0] $values[2] $values[3]; FY26 = $values[0]; FY25 = $values[1]; Q1FY27 = $values[2]; Q1FY26 = $values[3] }
}
$segmentRows | Format-Table -AutoSize
$unallocated = foreach ($index in 0..3) {
    $reportedIndex = @(0, 1, 3, 4)[$index]
    $operatingIncome = $reported.OperatingIncome[$reportedIndex]
    $operatingIncome - $segments.GlobalBusinessIncome[$index] - $segments.ConsumerIncome[$index] - $segments.MailchimpIncome[$index]
    if ($reported.Revenue[$reportedIndex] -ne ($segments.GlobalBusinessRevenue[$index] + $segments.ConsumerRevenue[$index] + $segments.MailchimpRevenue[$index])) {
        throw 'Segment revenue reconciliation failed.'
    }
}
Write-Output "Unallocated corporate items FY26, FY25, Q1 FY27, Q1 FY26: $($unallocated -join ', ')"
Write-Output "Unallocated corporate items TTM: $(Get-TrailingValue $unallocated[0] $unallocated[2] $unallocated[3])"

$totalPrincipal = $notesPrincipal + $securedPrincipal
$maturityTotal = [decimal]0
foreach ($principal in $fiscalPrincipal) { $maturityTotal += $principal }
if ($maturityTotal -ne $totalPrincipal) { throw 'Debt maturity reconciliation failed.' }
Write-Output "Debt principal: $totalPrincipal. Carrying value: $($totalPrincipal - $debtIssuanceCosts). Principal less unrestricted cash and current investments: $($totalPrincipal - $corporateCash - $corporateCurrentInvestments)"
$sharesProxy = $basicSharesNov23 + $q1WeightedDilutedShares - $q1WeightedBasicShares
Write-Output "Latest basic millions: $basicSharesNov23. Estimated diluted millions: $sharesProxy"
Write-Output "FY26, FY25 TurboTax blended revenue / U.S. federal unit: $($annualTurboTaxRevenue[0] / $annualTurboTaxUSUnits[0]), $($annualTurboTaxRevenue[1] / $annualTurboTaxUSUnits[1])"
Write-Output "FY26 TurboTax Live revenue implied from rounded mix: $($annualTurboTaxRevenue[0] * $annualTurboTaxLiveMix)"
Write-Output "TurboTax FY26 units / IRS season returns, scale proxy: $([decimal]100 * $annualTurboTaxUSUnits[0] / $irsReturns)%"
Write-Output "TTM long-term investment net gains: $(Get-TrailingValue $investmentGains[0] $investmentGains[2] $investmentGains[3])"
