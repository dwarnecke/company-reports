$ErrorActionPreference = 'Stop'

# USD millions, using the original 2025 comparative instead of the rounded 2026 comparative.
$fiscal2025 = [decimal[]]@(6842.2,1572.7,-245.2,-279.4,-388.3,108.4,314.7,144.5,78.2,10556.5,261.4)
$nineMonths2026 = [decimal[]]@(9871,2592,-292,-405,-555,188,545,147,111,10933,-145)
$nineMonths2025 = [decimal[]]@(4648.1,1042.8,-175.7,-189.2,-267.7,67,197.8,116.3,49.8,10556.5,74.8)
$tradeChangesFY2025 = [decimal[]]@(159.8,287.8,-186.8,19.9,-326.4)
$tradeChanges2026 = [decimal[]]@(-503,-317,-151,-29,473)
$tradeChanges2025 = [decimal[]]@(-229.4,161.9,-256.7,12.9,176.7)
$nonTradeFY2025 = [decimal[]]@(-11,-67.7)
$nonTrade2026 = [decimal[]]@(17,-91)
$nonTrade2025 = [decimal[]]@(-77.9,-56.5)
$adjustmentsFY2025 = [decimal[]]@(59.6,83.7,44.9,131.7)
$adjustments2026 = [decimal[]]@(33,111,64,17)
$adjustments2025 = [decimal[]]@(42.5,79.8,35,131.7)
$proFormaFY2025 = [decimal]17283.7
$proFormaYTD2026 = [decimal]13433
$proFormaYTD2025 = [decimal]10358
$preCloseBeacon2025 = [decimal]2694.6
$reportedFY2025DebtExtinguishment = [decimal]49.7
$reportedYTD2025DebtExtinguishment = [decimal]45.7

function Total($Items) {
    $sum = [decimal]0
    foreach ($item in $Items) { $sum += $item }
    $sum
}

$factor = [decimal]1
for ($i=0; $i -lt 2; $i++) { $factor *= [decimal]1.10 }
if ([decimal]121/$factor -ne 100) { throw 'Known calculation failed.' }
$names = @('Sales','Gross profit','Operating income','Net income','Common net income','Depreciation','Amortization','SBC','Capex','Net cash acquisitions','Operating cash flow')
$recomputed = @{}
for ($i=0; $i -lt $names.Count; $i++) { $recomputed[$names[$i]] = $fiscal2025[$i]+$nineMonths2026[$i]-$nineMonths2025[$i] }
$trade = (Total $tradeChanges2025)-(Total $tradeChanges2026)-(Total $tradeChangesFY2025)
$fullChanges = $trade+(Total $nonTrade2025)-(Total $nonTrade2026)-(Total $nonTradeFY2025)
$normalized = $recomputed['Operating income'] + (Total $adjustmentsFY2025)+(Total $adjustments2026)-(Total $adjustments2025)
$fullPerimeter = $proFormaFY2025+$proFormaYTD2026-$proFormaYTD2025-$preCloseBeacon2025
$cfoLessCapex = $recomputed['Operating cash flow']-$recomputed.Capex
$da = $recomputed.Depreciation+$recomputed.Amortization

$earlier = (Get-Content -LiteralPath (Join-Path $PSScriptRoot '..\04-refute.md') -Encoding UTF8 -Raw).Replace([char]0x2212,[char]0x002d)
$refuteInputs = @{'Sales'='12,065.1'; 'Gross profit'='3,121.9'; 'Operating income'='-361.5'; 'Net income'='-495.2';
    'Common net income'='-675.6'; 'Depreciation'='229.4'; 'Amortization'='661.9'; 'SBC'='175.2'; 'Capex'='139.4';
    'Net cash acquisitions'='10,933.0'; 'Operating cash flow'='41.6'}
foreach ($label in $names) {
    $formatted = $recomputed[$label].ToString('#,0.0',[System.Globalization.CultureInfo]::InvariantCulture)
    if ($formatted -ne $refuteInputs[$label] -or !$earlier.Contains($formatted)) { throw "Trailing value mismatch at $label." }
}
if ($trade -ne [decimal]438.1 -or $fullChanges -ne [decimal]456.4 -or $normalized -ne [decimal]-105.6 -or
    $da -ne [decimal]891.3 -or $fullPerimeter -ne [decimal]17664.1 -or $cfoLessCapex -ne [decimal]-97.8) {
    throw 'Trailing calculations disagree with the refute report.'
}

$recomputed | Format-Table -AutoSize
[pscustomobject]@{ DA=$da; TradeWorkingCapitalInvestment=$trade; AllWorkingCapitalInvestment=$fullChanges;
    OperatingIncomeAfterFourAdjustments=$normalized; CashFlowLessCapex=$cfoLessCapex; FullPerimeterSales=$fullPerimeter;
    Q4DebtExtinguishment=$reportedFY2025DebtExtinguishment-$reportedYTD2025DebtExtinguishment;
    AppliedR1ValueEffect=[decimal]0 } | Format-List
