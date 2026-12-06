$ErrorActionPreference = 'Stop'

# Caterpillar March 26, 2026 Form 8-K exhibit 99.2, annual recast,
# and September 2026 Form 10-Q, MD&A. USD millions.
$segments = @(
    @{Name='Construction Industries'; FY25Sales=25060; FY24Sales=25455; FY25Profit=4675; FY24Profit=6165; FY25Cost=18393; NineMonth26Sales=23490; NineMonth25Sales=18134; NineMonth26Profit=5313; NineMonth25Profit=3645}
    @{Name='Resource Industries'; FY25Sales=15920; FY24Sales=15745; FY25Profit=2151; FY24Profit=2676; FY25Cost=11898; NineMonth26Sales=13060; NineMonth25Sales=11546; NineMonth26Profit=1693; NineMonth25Profit=1730}
    @{Name='Power & Energy'; FY25Sales=28624; FY24Sales=25506; FY25Profit=6256; FY24Profit=5598; FY25Cost=19463; NineMonth26Sales=24053; NineMonth25Sales=20283; NineMonth26Profit=5620; NineMonth25Profit=4475}
    @{Name='Financial Products'; FY25Sales=4220; FY24Sales=4053; FY25Profit=966; FY24Profit=932; FY25Cost=$null; NineMonth26Sales=3418; NineMonth25Sales=3125; NineMonth26Profit=837; NineMonth25Profit=704}
)
$allOtherFY25Profit = [decimal]-8
$allOtherFY25Sales = [decimal]327
$allOtherFY24Sales = [decimal]344
$consolidatedFY25Profit = [decimal]11151
$consolidatedFY25Sales = [decimal]67589
$consolidatedFY24Sales = [decimal]64809
$fy25Services = [decimal]24000
$septemberBacklog = [decimal]78100
$backlogBeyondTwelveMonths = [decimal]32600

function Get-Percent {
    param([decimal]$Numerator, [decimal]$Denominator)
    return [decimal]100 * $Numerator / $Denominator
}

if ((Get-Percent 2 5) -ne [decimal]40) {
    throw 'Percentage check failed.'
}

$segmentFY25Profit = $allOtherFY25Profit
$segmentFY25Sales = $allOtherFY25Sales
$segmentFY24Sales = $allOtherFY24Sales
foreach ($segment in $segments) {
    $segmentFY25Profit += [decimal]$segment.FY25Profit
    $segmentFY25Sales += [decimal]$segment.FY25Sales
    $segmentFY24Sales += [decimal]$segment.FY24Sales
    $ttmSales = [decimal]$segment.FY25Sales + [decimal]$segment.NineMonth26Sales - [decimal]$segment.NineMonth25Sales
    $ttmProfit = [decimal]$segment.FY25Profit + [decimal]$segment.NineMonth26Profit - [decimal]$segment.NineMonth25Profit
    $costPct = if ($null -ne $segment.FY25Cost) { Get-Percent $segment.FY25Cost $segment.FY25Sales }
    [pscustomobject][ordered]@{
        Segment = $segment.Name
        FY24ProfitMarginPct = Get-Percent $segment.FY24Profit $segment.FY24Sales
        FY25ProfitMarginPct = Get-Percent $segment.FY25Profit $segment.FY25Sales
        FY25CostOfGoodsAsPctOfSales = $costPct
        TTMSales = $ttmSales
        TTMProfit = $ttmProfit
        TTMProfitMarginPct = Get-Percent $ttmProfit $ttmSales
    } | Format-List
}

[pscustomobject][ordered]@{
    FY25CorporateRevenueEliminations = $consolidatedFY25Sales - $segmentFY25Sales
    FY24CorporateRevenueEliminations = $consolidatedFY24Sales - $segmentFY24Sales
    FY25OperatingProfitReconciliation = $consolidatedFY25Profit - $segmentFY25Profit
    FY25ServicesAsPctOfConsolidatedSales = Get-Percent $fy25Services $consolidatedFY25Sales
    BacklogExpectedWithinTwelveMonths = $septemberBacklog - $backlogBeyondTwelveMonths
} | Format-List
