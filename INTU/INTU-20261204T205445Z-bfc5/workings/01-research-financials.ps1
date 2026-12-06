$ErrorActionPreference = 'Stop'

# USD millions, positive amounts are investment or expense unless stated.
# Intuit FY26 Form 10-K, Item 8, and FY27 Q1 Form 10-Q, Part I Item 1.
$filed = [ordered]@{
    Revenue = @(21448,18831,16285,4354,3885)
    EBIT = @(5884,4923,3630,868,534)
    Interest = @(256,247,242,72,58)
    NetIncome = @(4566,3869,2963,695,446)
    Depreciation = @(187,172,159,47,44)
    AcquiredAmortization = @(659,637,630,165,165)
    CashPPE = @(175,84,191,75,38)
    OperatingAssetLiabilityCashFlow = @(-4,-206,-429,-349,-636)
    IncomeTaxReceivableCashFlow = @(-74,27,-48,92,19)
    OperatingLeaseLiabilityCashFlow = @(-93,-77,-71,-35,-23)
    SBC = @(2056,1968,1940,495,543)
    NetCashAcquisitions = @(0,184,83,126,0)
    LoanOriginations = @(6755,3992,2538,1798,1297)
    LoanSales = @(2210,562,234,781,213)
    LoanRepayments = @(4253,2706,2068,1048,876)
    CreditLossProvision = @(237,134,118,64,40)
    RnD = @(3376,2928,2754,788,843)
    OperatingCashFlow = @(8838,6207,4884,1062,637)
    RepurchaseCash = @(5412,2772,1988,1472,854)
    Restructuring = @(293,15,223,11,0)
}
$annualCapitalizedSoftware = [decimal[]](46,40,59)
$commonMillions = [decimal]'263.469358'
$reportedIncrementalDilutionMillions = [decimal]1
$grossDebt = [decimal]6970
$cashAndCurrentInvestments = [decimal]5321
$creditFacility = [decimal]2200
$tradeCostForHistoricalBuybacks = [decimal[]](5463,2793,1978)
$thousandsOfHistoricalSharesBought = [decimal[]](13366,4319,3427)
$cashForMailchimp = [decimal]3680
$mailchimpPurchase = [decimal]12000
$federalUnitsMillions = [decimal[]](39.0,39.9)
$turboTaxRevenue = [decimal[]](5296,4933)

if (([decimal]'1.10' * [decimal]'1.10') -ne [decimal]'1.21') {
    throw 'Decimal arithmetic check failed.'
}

function Get-TrailingValue([decimal[]]$values) {
    return $values[0] + $values[3] - $values[4]
}

$filed['DA'] = for ($i = 0; $i -lt 5; $i++) {
    [decimal]$filed.Depreciation[$i] + [decimal]$filed.AcquiredAmortization[$i]
}
$filed['WorkingCapitalInvestment'] = for ($i = 0; $i -lt 5; $i++) {
    -[decimal]$filed.OperatingAssetLiabilityCashFlow[$i] +
      [decimal]$filed.IncomeTaxReceivableCashFlow[$i] +
      [decimal]$filed.OperatingLeaseLiabilityCashFlow[$i]
}
$filed['NetLoanInvestment'] = for ($i = 0; $i -lt 5; $i++) {
    [decimal]$filed.LoanOriginations[$i] - [decimal]$filed.LoanSales[$i] - [decimal]$filed.LoanRepayments[$i]
}

foreach ($row in $filed.GetEnumerator()) {
    '{0,-36} {1,7} {2,7} {3,7} {4,7}' -f $row.Key, (Get-TrailingValue $row.Value), $row.Value[0], $row.Value[1], $row.Value[2]
}
'Annual capex including capitalized software:'
for ($i = 0; $i -lt 3; $i++) { [decimal]$filed.CashPPE[$i] + $annualCapitalizedSoftware[$i] }
'Annual average trade-cost purchase price by fiscal year, approximate:'
for ($i = 0; $i -lt 3; $i++) { [decimal]::Round($tradeCostForHistoricalBuybacks[$i] * 1000 / $thousandsOfHistoricalSharesBought[$i], 1) }
'TurboTax yield proxies, USD per reported US unit:'
for ($i = 0; $i -lt 2; $i++) { [decimal]::Round($turboTaxRevenue[$i] / $federalUnitsMillions[$i], 1) }
'Net debt before long-term investments: {0}' -f ($grossDebt - $cashAndCurrentInvestments)
'Cash, short-term investments and undrawn corporate revolver: {0}' -f ($cashAndCurrentInvestments + $creditFacility)
'LTM EBIT/interest: {0:N2}' -f ((Get-TrailingValue $filed.EBIT) / (Get-TrailingValue $filed.Interest))
'LTM gross debt divided by EBIT plus D&A, unadjusted: {0:N2}' -f ($grossDebt / ((Get-TrailingValue $filed.EBIT) + (Get-TrailingValue $filed.DA)))
'Diluted share estimate, millions: {0:N2}' -f ($commonMillions + $reportedIncrementalDilutionMillions)
'Mailchimp sale EV divided by buy price: {0:P0}' -f ($cashForMailchimp / $mailchimpPurchase)
