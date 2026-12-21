$ErrorActionPreference = 'Stop'

# SEC Werner FY2025 10-K and September 2026 10-Q. USD millions.
# Order: 9M 2026, 9M 2025, FY2025, FY2024, FY2023.
$financials = [ordered]@{
    'Revenue'                  = [decimal[]](2693.045, 2236.761, 2974.396, 3030.258, 3283.499)
    'Operating income'         = [decimal[]](37.904, 47.468, 11.657, 66.148, 176.416)
    'Net income'               = [decimal[]](7.469, 12.318, -22.998, 33.570, 112.290)
    'Net income to Werner'     = [decimal[]](8.683, 13.389, -14.399, 34.233, 112.382)
    'Interest expense'         = [decimal[]](34.361, 28.825, 39.053, 39.212, 33.535)
    'D&A'                      = [decimal[]](231.871, 212.990, 286.321, 290.405, 299.509)
    'Gross cash capex'          = [decimal[]](166.453, 164.554, 250.364, 413.799, 598.785)
    'Disposal proceeds'        = [decimal[]](137.799, 71.254, 87.618, 178.912, 190.087)
    'Receivables release'      = [decimal[]](-44.897, -45.838, -3.262, 53.260, 73.921)
    'Other current asset release' = [decimal[]](6.177, -7.585, -16.422, 16.703, 10.266)
    'Payables source'          = [decimal[]](15.251, 11.445, -16.700, -10.391, 3.288)
    'Other current liability source' = [decimal[]](-9.936, 4.245, -11.806, 23.423, 8.970)
    'Noncash SBC'              = [decimal[]](9.014, 7.695, 10.691, 8.856, 11.943)
    'Acquisitions cash'        = [decimal[]](184.755, 0, 0, 0, 0.188)
    'Equity investment cash'  = [decimal[]](2.000, 6.032, 6.042, 6.042, 2.931)
    'Equity-method investment cash' = [decimal[]](2.865, 3.060, 4.360, 3.820, 3.385)
    'Cash from operations'     = [decimal[]](188.718, 119.539, 181.830, 329.734, 474.366)
}
$buybacks = [decimal[]](55.553, 67.069)
$sharesBought = [decimal[]](2.113007, 1.787810)
$sharesOctober = [decimal]59.977156
$incrementalDilution = [decimal]0.328
$combined9m = [decimal]2742.817
$firstFleetFY25Sales = [decimal]618.093 # SEC Form 8-K/A, Exhibit 99.3.
$combined9mPrior = [decimal]2702.952
$openingShares = [decimal]61.850434 # December 2024 point-in-time balance.
$gaapDebt = [decimal]803
$financeLeaseDebt = [decimal]44.353
$cashSeptember = [decimal]39.2
$refinancedDraw = [decimal]465
$newFacility = [decimal]1100
$lettersOfCreditSeptember = [decimal]31.9
$equityFY24 = [decimal]1455.932
$equityFY25 = [decimal]1362.892
$debtFY24 = [decimal]650
$debtFY25 = [decimal]752
$cashFY24 = [decimal]40.752
$cashFY25 = [decimal]59.922
$normalizationAdjustments = [decimal[]](-45.7, -7.815, 44.225, 18, 3.4, 0.4)
$taxRate = [decimal]0.25
$firstFleetOperatingIncome = [decimal]13.096
$firstFleetDealAndProperty = [decimal]282.8
$firstFleetSynergies = [decimal]18

if (([decimal]1.10 * [decimal]1.10) -ne [decimal]1.21) { throw 'Decimal check failed.' }
Write-Output 'Decimal check: 1.10 x 1.10 = 1.21'

$financials['Net cash capex'] = [decimal[]](0, 0, 0, 0, 0)
$financials['Working capital investment'] = [decimal[]](0, 0, 0, 0, 0)
for ($index = 0; $index -lt 5; $index++) {
    $financials['Net cash capex'][$index] = $financials['Gross cash capex'][$index] - $financials['Disposal proceeds'][$index]
    $financials['Working capital investment'][$index] = -($financials['Receivables release'][$index] + $financials['Other current asset release'][$index] + $financials['Payables source'][$index] + $financials['Other current liability source'][$index])
}
$trailing = @{}
Write-Output '| Line | LTM | FY25 | FY24 | FY23 |'
Write-Output '|---|---:|---:|---:|---:|'
foreach ($line in $financials.Keys) {
    $values = $financials[$line]
    $trailing[$line] = $values[2] + $values[0] - $values[1]
    Write-Output ('| {0} | {1:F3} | {2:F3} | {3:F3} | {4:F3} |' -f $line, $trailing[$line], $values[2], $values[3], $values[4])
}

$firstFleetQ4Sales = $firstFleetFY25Sales - ($combined9mPrior - $financials['Revenue'][1])
$proFormaLtm = $combined9m + ($financials['Revenue'][2] - $financials['Revenue'][1]) + $firstFleetQ4Sales
Write-Output ('Full ownership LTM proxy: {0:F3} million' -f $proFormaLtm)
Write-Output ('Diluted October proxy: {0:F6} million' -f ($sharesOctober + $incrementalDilution))
Write-Output ('Basic share count change since FY24: {0:P2}' -f ($sharesOctober / $openingShares - 1))
Write-Output ('2025 and 2024 repurchase averages: {0:F2}, {1:F2}' -f ($buybacks[0] / $sharesBought[0]), ($buybacks[1] / $sharesBought[1]))
Write-Output ('LTM EBIT coverage: {0:F2}x; LTM (EBIT + D&A) coverage: {1:F2}x' -f ($trailing['Operating income'] / $trailing['Interest expense']), (($trailing['Operating income'] + $trailing['D&A']) / $trailing['Interest expense']))
Write-Output ('September net debt including finance leases: {0:F3}; October availability if letters of credit unchanged: {1:F3}' -f ($gaapDebt + $financeLeaseDebt - $cashSeptember), ($newFacility - $refinancedDraw - $lettersOfCreditSeptember))
$normalizedFY25 = $financials['Operating income'][2]
foreach ($adjustment in $normalizationAdjustments) { $normalizedFY25 += $adjustment }
$averageFunding = ($equityFY24 + $debtFY24 - $cashFY24 + $equityFY25 + $debtFY25 - $cashFY25) / 2
Write-Output ('FY25 normalized EBIT bridge: {0:F3}; average book equity plus debt minus cash: {1:F3}; GAAP / normalized after-tax return proxy: {2:P2} / {3:P2}' -f $normalizedFY25, $averageFunding, ($financials['Operating income'][2]*(1-$taxRate)/$averageFunding), ($normalizedFY25*(1-$taxRate)/$averageFunding))
Write-Output ('FirstFleet FY25 operating margin: {0:P2}; deal and property headline pretax EBIT yield before / after advertised synergies: {1:P2} / {2:P2}' -f ($firstFleetOperatingIncome/$firstFleetFY25Sales), ($firstFleetOperatingIncome/$firstFleetDealAndProperty), (($firstFleetOperatingIncome+$firstFleetSynergies)/$firstFleetDealAndProperty))
