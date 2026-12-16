$ErrorActionPreference = 'Stop'

# Amounts in USD millions except share counts. Source keys appear in the research document.
# Each row is FY2018 to FY2025, then the nine months to September 2025 and September 2026.
$inputs = [ordered]@{
    Revenue = [decimal[]](4977.0,4747.0,4552.8,5608.7,6604.4,5498.9,5290.5,5674.3,4274.7,4552.5)
    EBIT = [decimal[]](375.8,207.8,286.7,533.7,600.4,296.4,165.2,168.9,132.4,166.9)
    NetIncome = [decimal[]](268.9,147.0,211.7,405.4,457.8,238.5,117.0,103.6,81.5,119.6)
    DA = [decimal[]](291.3,292.9,290.5,296.2,350.0,382.5,413.7,450.0,338.8,328.1)
    TransportCapex = [decimal[]](385.1,335.3,274.8,399.4,535.1,660.1,414.0,352.0,311.5,290.3)
    OtherCapex = [decimal[]](36.9,61.7,49.7,49.5,52.9,42.3,65.1,32.8,25.1,42.0)
    AssetSales = [decimal[]](90.5,90.1,87.4,177.8,126.3,128.6,98.8,95.6,78.9,123.6)
    Receivables = [decimal[]](-62.8,119.9,-65.4,-162.0,51.6,42.4,70.1,17.9,-1.8,-155.0)
    OtherAssets = [decimal[]](-9.0,-3.3,-15.3,-46.0,-43.4,-21.2,-6.5,6.5,-14.1,-29.4)
    Claims = [decimal[]](8.8,-12.6,3.8,6.8,8.5,9.4,38.0,8.8,1.3,-19.3)
    Payables = [decimal[]](3.0,-35.3,56.5,70.2,-42.2,-32.6,-32.7,-20.7,-22.8,40.9)
    OtherLiabilities = [decimal[]](-9.1,-46.2,50.9,-17.4,0.7,-37.6,11.5,4.4,13.5,77.5)
    SBC = [decimal[]](10.9,-2.3,7.3,13.3,15.8,15.6,12.4,17.0,13.0,13.2)
    AcquisitionsNet = [decimal[]](0,0,0,271.3,31.7,240.2,393.2,0,0,0)
    LeaseFleetCapex = [decimal[]](90.5,68.7,94.5,91.7,105.6,105.2,60.2,69.8,62.4,22.3)
    OffLeaseSales = [decimal[]](21.9,20.7,22.7,17.0,25.8,34.6,32.7,18.4,14.2,15.8)
    LeasePrincipalReceipts = [decimal[]](72.7,78.7,69.0,75.8,83.5,74.9,62.0,61.5,46.1,46.2)
    VentureAndNotes = [decimal[]](0,0,10.4,5.2,24.2,27.6,2.6,13.2,13.2,0.6)
    CFO = [decimal[]](566.5,636.3,618.2,566.1,856.4,680.0,686.1,637.4,451.4,403.2)
}
$shareA = [decimal]83029500
$shareB = [decimal]92344393
$q3IncrementalDilution = [decimal]0.9
$lastInterest = [decimal]33.8 + [decimal]12 - [decimal]25.9
$litigationInterestReversal = [decimal]7.2
$capitalPeriods = @(
    @{ Name='FY2024'; Equity=[decimal]2986.9; Debt=[decimal]523.4; Cash=[decimal]117.6; Securities=[decimal]47.9 },
    @{ Name='FY2025'; Equity=[decimal]3024.7; Debt=[decimal]402.5; Cash=[decimal]201.5; Securities=[decimal]41.8 },
    @{ Name='Sep2025'; Equity=[decimal]3021.0; Debt=[decimal]522.8; Cash=[decimal]194.1; Securities=[decimal]41.6 },
    @{ Name='Sep2026'; Equity=[decimal]3097.4; Debt=[decimal]393.6; Cash=[decimal]326.2; Securities=[decimal]33.8 }
)
$buybacks = @(
    @{ Period='FY2023'; Cost=[decimal]66.9; Shares=[decimal]2505267 },
    @{ Period='FY2024'; Cost=[decimal]29.5; Shares=[decimal]1289769 },
    @{ Period='FY2025'; Cost=[decimal]14.6; Shares=[decimal]621818 },
    @{ Period='9M2026'; Cost=[decimal]5.2; Shares=[decimal]212208 }
)
$cashAndSecurities = [decimal]360
$grossDebtAndFinanceLeases = [decimal]393.6
$unusedCommittedCredit = [decimal]636.9
$fuelSurchargeFY2025 = [decimal]580.4
$fuelSurcharge9M2025 = [decimal]434.7
$fuelSurcharge9M2026 = [decimal]636.0
$truckloadFY2025RevenueWithFuel = [decimal]2874.8
$truckload9M2026RevenueWithFuel = [decimal]2308.7
$truckload9M2025RevenueWithFuel = [decimal]2164.8
$proForma2024WithCowan = [decimal]5870.0

if (([decimal]100 * [decimal]1.1 * [decimal]1.1) -ne [decimal]121) {
    throw 'Known decimal result failed.'
}

$grid = @{}
for ($idx = 0; $idx -lt 10; $idx++) {
    $grid[$idx] = [ordered]@{}
    foreach ($key in $inputs.Keys) { $grid[$idx][$key] = $inputs[$key][$idx] }
    $p = $grid[$idx]
    $p['GrossPPECapex'] = $p.TransportCapex + $p.OtherCapex
    $p['NetPPECapex'] = $p.GrossPPECapex - $p.AssetSales
    $p['OperatingWCInvestment'] = -($p.Receivables + $p.OtherAssets + $p.Claims + $p.Payables + $p.OtherLiabilities)
}
$ltm = [ordered]@{}
foreach ($key in $grid[7].Keys) { $ltm[$key] = $grid[7][$key] + $grid[9][$key] - $grid[8][$key] }

'| Line | TTM Sep 2026 | FY2025 | FY2024 | FY2023 |'
'|---|---:|---:|---:|---:|'
foreach ($key in $ltm.Keys) {
    '| {0} | {1:N1} | {2:N1} | {3:N1} | {4:N1} |' -f $key,$ltm[$key],$grid[7][$key],$grid[6][$key],$grid[5][$key]
}
''
'| Line | FY2022 | FY2021 | FY2020 | FY2019 | FY2018 |'
'|---|---:|---:|---:|---:|---:|'
foreach ($key in $ltm.Keys) {
    '| {0} | {1:N1} | {2:N1} | {3:N1} | {4:N1} | {5:N1} |' -f $key,$grid[4][$key],$grid[3][$key],$grid[2][$key],$grid[1][$key],$grid[0][$key]
}
''
$shares = ($shareA + $shareB) / [decimal]1000000 + $q3IncrementalDilution
"Latest outstanding Class B equivalents plus incremental Q3 dilution, millions: $shares"
"TTM EBIT / reported interest expense: $([decimal]::Round($ltm.EBIT / $lastInterest,2))"
"TTM EBIT / interest with litigation reversal removed: $([decimal]::Round($ltm.EBIT / ($lastInterest + $litigationInterestReversal),2))"
$oldMargin = [decimal]0
$newMargin = [decimal]0
for ($idx = 0; $idx -le 7; $idx++) {
    $margin = $grid[$idx].EBIT / $grid[$idx].Revenue * 100
    'FY{0} margin: {1:N2}%' -f (2018+$idx),$margin
    if ($idx -le 2) { $oldMargin += $margin }
    if ($idx -ge 4) { $newMargin += $margin }
}
'FY2018-20 mean {0:N2}% | FY2022-25 mean {1:N2}%' -f ($oldMargin/3),($newMargin/4)
foreach ($p in $capitalPeriods) {
    $p['InvestedCapital'] = $p.Equity + $p.Debt - $p.Cash - $p.Securities
    '{0} book invested capital: {1:N1}' -f $p.Name,$p.InvestedCapital
}
'FY2025 mechanical ROIC: {0:N1}%' -f ($grid[7].EBIT * [decimal]0.75 / (($capitalPeriods[0].InvestedCapital + $capitalPeriods[1].InvestedCapital)/2) * 100)
'TTM mechanical ROIC on average September 2025 and September 2026 book capital: {0:N1}%' -f ($ltm.EBIT * [decimal]0.75 / (($capitalPeriods[2].InvestedCapital + $capitalPeriods[3].InvestedCapital)/2) * 100)
foreach ($p in $buybacks) { '{0} buyback cash/share: {1:N2}' -f $p.Period,($p.Cost*1000000/$p.Shares) }
'Net debt {0:N1} | Cash, securities and unused committed credit {1:N1}' -f ($grossDebtAndFinanceLeases-$cashAndSecurities),($cashAndSecurities+$unusedCommittedCredit)
'Fuel surcharge {0:N1} TTM | {1:N1}% of 9M revenue growth | TTM Truckload GAAP segment revenue with fuel {2:N1}' -f ($fuelSurchargeFY2025+$fuelSurcharge9M2026-$fuelSurcharge9M2025),(($fuelSurcharge9M2026-$fuelSurcharge9M2025)/($inputs.Revenue[9]-$inputs.Revenue[8])*100),($truckloadFY2025RevenueWithFuel+$truckload9M2026RevenueWithFuel-$truckload9M2025RevenueWithFuel)
'FY2025 change against combined FY2024 with Cowan: {0:N1}%' -f (($grid[7].Revenue/$proForma2024WithCowan-1)*100)
