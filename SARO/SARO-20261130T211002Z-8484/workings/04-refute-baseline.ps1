$ErrorActionPreference = 'Stop'

# Source values in USD millions from StandardAero FY2025 Form 10-K pp. 76, 79
# and Q3 2026 Form 10-Q pp. 6, 9, preserving the cash-flow statement signs.
$sourceRows = @'
Item,FY2025,NineMonths2026,NineMonths2025
Revenue,6062.513,4783.999,4462.493
CostOfRevenue,5165.060,4013.943,3785.429
GAAPOperatingIncome,551.069,472.645,401.835
NetIncome,277.417,270.007,198.776
InterestExpense,174.217,119.933,132.192
IncomeTaxes,99.435,82.705,70.867
CashFlowDA,193.664,147.193,145.329
SBC,13.237,15.743,10.017
Receivables,-73.722,-257.237,-122.580
ContractAssets,-156.503,-263.884,-210.300
Inventory,19.327,75.159,-109.713
Prepaids,-15.816,4.756,-21.150
PayablesAndAccruals,41.385,140.367,92.353
ContractLiabilities,11.296,-35.836,28.633
RelatedParties,-0.907,-0.438,-0.475
CFO,316.705,81.671,-6.304
GrossCapex,-82.408,-67.343,-66.733
IntangiblePurchases,-30.403,-180.595,-30.000
AcquisitionsNet,1.285,-33.142,1.285
'@ | ConvertFrom-Csv
$wcComponents = 'Receivables', 'ContractAssets', 'Inventory', 'Prepaids', 'PayablesAndAccruals', 'ContractLiabilities', 'RelatedParties'
$baseline = [ordered]@{}

if (([decimal]10 - [decimal]7 + [decimal]11) -ne [decimal]14) {
    throw 'Known trailing roll test failed.'
}
foreach ($item in $sourceRows) {
    $baseline[$item.Item] = ([decimal]$item.FY2025 - [decimal]$item.NineMonths2025) + [decimal]$item.NineMonths2026
}
$baseline['NoncashWorkingCapitalInvestment'] = [decimal]0
foreach ($item in $wcComponents) {
    $baseline.NonCashWorkingCapitalInvestment -= $baseline[$item]
}
$baseline['GrossProfit'] = $baseline.Revenue - $baseline.CostOfRevenue
$baseline['OperatingMarginPercent'] = [decimal]100 * $baseline.GAAPOperatingIncome / $baseline.Revenue
$baseline['AfterCapexAndLicenses'] = $baseline.CFO + $baseline.GrossCapex + $baseline.IntangiblePurchases
$baseline['AfterCapexLicensesAndAcquisitions'] = $baseline.AfterCapexAndLicenses + $baseline.AcquisitionsNet
$baseline['QuarterFour2025CFO'] = [decimal]316.705 - ([decimal]-6.304)
[pscustomobject]$baseline | Format-List | Out-String -Width 150
