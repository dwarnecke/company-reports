[CmdletBinding()]
param()

$ErrorActionPreference = 'Stop'

# USD billions unless noted. Filings and prices referenced in 02-model-assumptions.md.
$salesforcePretax = @(9.520,7.438,4.950,9.990)
$salesforceCashTaxes = @(1.282,2.061,1.027,0.648)
$salesforceTaxProvision = @(2.063,1.241,0.814,2.323)
$salesforceOperating = @(9.204,8.331,7.205,5.011)
$salesforceRevenue = @(45.309,41.525,37.895,34.857)
$adobeFy26Revenue = 26.642
$adobeFy26Ebit = 9.428
$adobeRate = 0.24
$adobeEquity = @(12.161,11.623)
$adobeDebt = @(6.092,6.210)
$adobeCashAndSecurities = @(5.947,6.595)
$solarWindsDealEv = 4.400
$solarWindsAdjEbitda = 0.3847
$inputPerMillion = 8.0
$outputPerMillion = 40.0
$standardActionPrice = 0.01
$advancedActionPrice = 0.10
$standardActions = 0.60
$smallPrompt = @(1000,150)
$largerPrompt = @(5000,500)
$actionBilledFraction = 0.75
$testIncrementalRevenue = @(0.48,2.0)

'| Benchmark | Derived result |'
'|---|---:|'
for ($i=0; $i -lt $salesforcePretax.Length; $i++) {
    '| Tax cash/provision to reported pretax, FY26/FY25/FY24/9M FY27 index {0} | {1:P1} / {2:P1} |' -f $i,($salesforceCashTaxes[$i]/$salesforcePretax[$i]),($salesforceTaxProvision[$i]/$salesforcePretax[$i])
}
for ($i=0; $i -lt $salesforceOperating.Length; $i++) {
    '| Operating margin, TTM/FY26/FY25/FY24 index {0} | {1:P1} |' -f $i,($salesforceOperating[$i]/$salesforceRevenue[$i])
}
$adobeInvested = ($adobeEquity[0]+$adobeDebt[0]-$adobeCashAndSecurities[0]+$adobeEquity[1]+$adobeDebt[1]-$adobeCashAndSecurities[1])/2
'| Adobe FY26 GAAP margin / simplified ROIC at uniform 24% tax | {0:P1} / {1:P1} |' -f ($adobeFy26Ebit/$adobeFy26Revenue),($adobeFy26Ebit*(1-$adobeRate)/$adobeInvested)
'| SolarWinds strategic bid EV / reported adjusted EBITDA | {0:N1}x |' -f ($solarWindsDealEv/$solarWindsAdjEbitda)
foreach ($prompt in @($smallPrompt,$largerPrompt)) {
    '| One uncached published-rate model call, {0} input / {1} output tokens | {2:F3} USD |' -f $prompt[0],$prompt[1],(($prompt[0]*$inputPerMillion+$prompt[1]*$outputPerMillion)/1000000)
}
$billedActionPrice = $standardActions*$standardActionPrice+(1-$standardActions)*$advancedActionPrice
'| Illustrative blended realized paid action (75% of list on 60/40 standard/advanced mix) | {0:F4} USD |' -f ($billedActionPrice*$actionBilledFraction)
foreach ($increment in $testIncrementalRevenue) {
    '| Paid actions needed if USD {0:N2}B entirely from external metering, billions | {1:N1} |' -f $increment,($increment/($billedActionPrice*$actionBilledFraction))
}
