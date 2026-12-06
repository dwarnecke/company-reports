$ErrorActionPreference = 'Stop'

# Revenue and operating income, USD millions. FY2021 and FY2023 Vertiv 10-Ks.
[decimal[]]$revenue = @(4431.2, 4370.6, 4998.1, 5691.5, 6863.2)
[decimal[]]$operatingIncome = @(206.1, 213.5, 259.9, 223.4, 872.2)
# Emerson FY2009 and FY2011 annual reports, Network Power.
[decimal[]]$emersonSales = @(6312, 5359)
[decimal[]]$emersonMargins = @(12.6, 10.6, 13.7, 11.1)
# APC FY2002 and FY2004 Forms 10-K.
[decimal[]]$apcRevenue = @(1470.344, 1300.025, 1700)
[decimal[]]$researchExpense = @(441.7, 416.6, 320.0)

$yearMargins = for ($i = 0; $i -lt $revenue.Count; $i++) {
    100 * $operatingIncome[$i] / $revenue[$i]
}
$display = for ($i = 0; $i -lt $yearMargins.Count; $i++) {
    [pscustomobject]@{Year = 2019 + $i; MarginPercent = [decimal]::Round($yearMargins[$i], 2)}
}
$display | Format-Table -AutoSize
[pscustomobject]@{
    VertivCovidRevenueChangePercent = [decimal]::Round(100 * ($revenue[1] / $revenue[0] - 1), 2)
    VertivCovidAverageMarginPercent = [decimal]::Round(($yearMargins[0] + $yearMargins[1] + $yearMargins[2]) / 3, 2)
    VertivDigestionAverageMarginPercent = [decimal]::Round(($yearMargins[3] + $yearMargins[4]) / 2, 2)
    EmersonDrawdownPercent = [decimal]::Round(100 * ($emersonSales[1] / $emersonSales[0] - 1), 2)
    EmersonAverageMarginPercent = ($emersonMargins[0] + $emersonMargins[1] + $emersonMargins[2] + $emersonMargins[3]) / 4
    APCDrawdownPercent = [decimal]::Round(100 * ($apcRevenue[1] / $apcRevenue[0] - 1), 2)
    APCRecoveryFromTroughPercent = [decimal]::Round(100 * ($apcRevenue[2] / $apcRevenue[1] - 1), 2)
    TrailingResearchExpense = $researchExpense[0] + $researchExpense[1] - $researchExpense[2]
} | Format-List
