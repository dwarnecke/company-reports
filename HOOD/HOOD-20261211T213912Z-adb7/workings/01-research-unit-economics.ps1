Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

# USD millions, volume units in millions except where labeled.
$q3Revenue = [decimal]1424
$q3FundedCustomersStart = [decimal]28.4
$q3FundedCustomersEnd = [decimal]28.7
$q3Churned = [decimal]0.4
$q3OperatingExpenses = [decimal]739
$q3OptionRevenue = [decimal]399
$q3OptionContracts = [decimal[]](324.2, 292.5, 287.9)
$q3EquityRevenue = [decimal]121
$q3EquityNotionalBillions = [decimal[]](333, 335, 324)
$q3CryptoRevenue = [decimal]120
$q3CryptoNotionalBillions = [decimal[]](10.9, 17.5, 21.4)
$q3EventRevenue = [decimal]173
$q3EventContractsBillions = [decimal[]](6.1, 4.7, 5.6)
$q3CardNetInterest = [decimal]50
$q3CardLossProvision = [decimal]61
$ttmDebtInterest = [decimal]38 # FY25 $32m + 9M26 $28m - 9M25 $22m
$ttmOperatingIncome = [decimal]2320
$fy25Income = [decimal]1883
$yearEndEquity = [decimal[]](7972, 9151)
$buybacks = @(
    [pscustomobject]@{ Period = 'FY24'; CostMillions = [decimal]257; RoundedSharesMillions = [decimal]10 }
    [pscustomobject]@{ Period = 'FY25'; CostMillions = [decimal]653; RoundedSharesMillions = [decimal]12 }
    [pscustomobject]@{ Period = '9M26 program'; CostMillions = [decimal]399; RoundedSharesMillions = [decimal]5 }
)
function Get-DecimalSum([decimal[]]$values) {
    [decimal]$sum = 0
    foreach ($value in $values) { $sum += $value }
    return $sum
}

if ((Get-DecimalSum ([decimal[]](0.1, 0.2))) -ne [decimal]0.3) { throw 'Decimal check failed' }

[decimal]$q3AverageCustomers = ($q3FundedCustomersStart + $q3FundedCustomersEnd) / 2
[pscustomobject]@{
    'Annualized Q3 revenue per funded customer, USD' = 4 * $q3Revenue / $q3AverageCustomers
    'Annualized Q3 operating cost per funded customer, USD' = 4 * $q3OperatingExpenses / $q3AverageCustomers
    'Q3 gross account churn as fraction of opening customers' = $q3Churned / $q3FundedCustomersStart
    'Options USD per contract' = $q3OptionRevenue / (Get-DecimalSum $q3OptionContracts)
    'Equity net yield, bp' = 10 * $q3EquityRevenue / (Get-DecimalSum $q3EquityNotionalBillions)
    'Crypto net yield, bp' = 10 * $q3CryptoRevenue / (Get-DecimalSum $q3CryptoNotionalBillions)
    'Events revenue, cents per reported contract' = $q3EventRevenue / (10 * (Get-DecimalSum $q3EventContractsBillions))
    'Card spread less credit provision, USD m' = $q3CardNetInterest - $q3CardLossProvision
    'TTM debt interest coverage, multiple' = ($ttmOperatingIncome + $ttmDebtInterest) / $ttmDebtInterest
    'FY25 accounting ROE, percent' = 200 * $fy25Income / (Get-DecimalSum $yearEndEquity)
} | Format-List
$buybacks | Select-Object Period, @{ Name = 'Average USD based on rounded shares'; Expression = { $_.CostMillions / $_.RoundedSharesMillions } } | Format-Table -AutoSize
