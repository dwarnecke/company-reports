$ErrorActionPreference = 'Stop'

# Consolidated GAAP operating income and revenue (USD millions).
# Molina FY2018 10-K, consolidated statements of income, and FY2025 10-K.
$first = @(
    @{ Period = 'FY2016'; OperatingIncome = 306; Revenue = 17782 }
    @{ Period = 'FY2017'; OperatingIncome = -555; Revenue = 19883 }
    @{ Period = 'FY2018'; OperatingIncome = 1131; Revenue = 18875 }
)
$second = @(
    @{ Period = 'FY2024'; OperatingIncome = 1707; Revenue = 40650 }
    @{ Period = 'FY2025'; OperatingIncome = 781; Revenue = 45426 }
    @{ Period = 'TTM through Sep 2026'; OperatingIncome = 172; Revenue = 44127 }
)
$medicaidChipPeak = [decimal]'93.876834'
$medicaidChipAug26 = [decimal]'72.8'
$exchangePremium2017 = [decimal]476
$exchangePremium2018 = [decimal]621
$federalSelections2017 = [decimal]'9.2'
$federalSelections2018 = [decimal]'8.746642'
$centeneRevenue2014 = [decimal]'16.560'
$centeneRevenue2019 = [decimal]'74.639'
$totalPremiumTTM = [decimal]41588
$mohMedicaidSep26 = [decimal]'4.372'
$cycleFinancials = @(
    @{ Year = 2016; NetIncome = 52; Depreciation = 182; CashCapex = 176; StockComp = 26; NetAcquisitions = 48; CashFlow = 673; WorkingChanges = -348, -69, 226, 473, -4, 92 }
    @{ Year = 2017; NetIncome = -512; Depreciation = 178; CashCapex = 86; StockComp = 46; NetAcquisitions = 0; CashFlow = 804; WorkingChanges = 103, -56, 263, 341, -12, -34 }
    @{ Year = 2018; NetIncome = 707; Depreciation = 127; CashCapex = 30; StockComp = 27; NetAcquisitions = 0; CashFlow = -314; WorkingChanges = -530, 6, -226, -574, 45, -21 }
)

function Get-Margin ([decimal]$operatingIncome, [decimal]$revenue) {
    return $operatingIncome / $revenue
}
if ((Get-Margin 7 100) -ne [decimal]'0.07') {
    throw 'Margin arithmetic check failed.'
}
foreach ($cycle in @(@{ Rows = $first; Label = '2016 to 2018' }, @{ Rows = $second; Label = '2024 to latest TTM' })) {
    $marginTotal = [decimal]0
    $margins = foreach ($row in $cycle.Rows) {
        $margin = Get-Margin $row.OperatingIncome $row.Revenue
        $marginTotal += $margin
        '{0} operating margin = {1:P2}' -f ($row.Period, $margin)
    }
    $margins
    '{0} simple observation average = {1:P2}' -f ($cycle.Label, ($marginTotal / $cycle.Rows.Count))
}
'Medicaid/CHIP point-in-time enrollment change = {0:P2}' -f ($medicaidChipAug26 / $medicaidChipPeak - 1)
'HealthCare.gov gross premium change per selection = {0:P2}' -f ($exchangePremium2018 / $exchangePremium2017 - 1)
'HealthCare.gov annualized premium selections proxy, USD bn: 2017 {0:N1}; 2018 {1:N1}' -f (
    ($exchangePremium2017 * $federalSelections2017 * 12 / 1000),
    ($exchangePremium2018 * $federalSelections2018 * 12 / 1000))
'Centene five-year revenue multiple = {0:N2}x' -f ($centeneRevenue2019 / $centeneRevenue2014)
'One point of TTM medical care ratio, USDm = {0:N2}' -f ($totalPremiumTTM / 100)
'Current Medicaid/CHIP national enrollment share proxy = {0:P2}' -f ($mohMedicaidSep26 / $medicaidChipAug26)
$olderRows = foreach ($year in $cycleFinancials) {
    $investment = [decimal]0
    foreach ($change in $year.WorkingChanges) {
        $investment -= [decimal]$change
    }
    [pscustomobject]@{
        Year = $year.Year
        NetIncome = $year.NetIncome
        Depreciation = $year.Depreciation
        CashCapex = $year.CashCapex
        StockComp = $year.StockComp
        NetAcquisitions = $year.NetAcquisitions
        WorkingCapitalInvestment = $investment
        OperatingCash = $year.CashFlow
    }
}
$olderRows | Format-Table -AutoSize
