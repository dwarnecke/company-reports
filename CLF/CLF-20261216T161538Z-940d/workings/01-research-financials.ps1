$ErrorActionPreference = 'Stop'

# USD millions. Annual figures from the FY25, FY22 and FY20 10-Ks.
# Interim figures from the September 2026 10-Q, with both periods on its basis.
$data = [ordered]@{
    Revenue = @(18610, 19185, 21996, 15760, 14297, 22989, 20444, 5354, 1990, 2332)
    EBIT = @(-1579, -763, 659, 49, -1248, 1939, 4012, -142, 429, 673)
    NetIncome = @(-1428, -714, 436, -198, -1193, 1376, 3033, -81, 293, 1128)
    ParentNetIncome = @(-1478, -760, 385, -230, -1235, 1335, 2988, -122, 293, 1128)
    DDandA = @(1235, 951, 973, 780, 963, 1034, 897, 308, 85, 89)
    CashCapex = @(561, 695, 646, 461, 421, 943, 705, 525, 656, 296)
    ReceivablesCashChange = @(134, 364, 120, -723, -215, 177, -722, -91, 255, 52)
    InventoryCashChange = @(315, -5, 670, 59, 399, 64, -1370, -146, -136, 44)
    PayablesCashChange = @(-78, -401, 22, 412, -31, -186, 374, 5, -62, -31)
    SBCorInterimProxy = @(57, 50, 41, (10+16+16), (10+16+15), 28, 18, 17, 18, 15)
    AcquisitionNetCash = @(0, 2512, 0, 0, 0, 31, 707, (658+869), 0, 0)
    OperatingCashFlow = @(-462, 105, 2267, 129, -449, 2423, 2785, -258, 563, 479)
    NetInterestExpense = @(594, 370, 289, 452, 442, 276, 337, 238, 101, 119)
}
$periodNames = @('FY25','FY24','FY23','9M26','9M25','FY22','FY21','FY20','FY19','FY18')
$reportedLtmAdjustedEbitdaInputs = @(37, 993, 58)
$reportedBasicShares = [decimal]570584966
$observedQuarterlyDilution = [decimal]2000000
$cash = [decimal]77
$availableAbl = [decimal]3169
$debtPrincipal = [decimal]7712
$repurchaseCash = [decimal]733
$repurchasedShares = [decimal]37.9
$yearEndCapital = [ordered]@{
    FY21 = @(5238, 5774, 48)
    FY22 = @(4249, 8032, 26)
    FY23 = @(3137, 8098, 198)
    FY24 = @(7065, 6867, 54)
    FY25 = @(7253, 6323, 57)
}
# Q3 segment results, divided by external steel tons as blended proxies.
$unitInputs = @(
    @{ Period='Q3 2026'; Tons=4.150; Revenue=5447; CashCOGS=4762; GrossProfit=454 },
    @{ Period='Q3 2025'; Tons=4.029; Revenue=4561; CashCOGS=4356; GrossProfit=-56 },
    @{ Period='FY2025'; Tons=16.229; Revenue=17953; CashCOGS=$null; GrossProfit=-909 },
    @{ Period='FY2024'; Tons=15.596; Revenue=18529; CashCOGS=$null; GrossProfit=13 }
)

if (([decimal]0.1 + [decimal]0.2) -ne [decimal]0.3) { throw 'Decimal check failed.' }
$periods = for ($i = 0; $i -lt $periodNames.Count; $i++) {
    $row = [ordered]@{ Period = $periodNames[$i] }
    foreach ($line in $data.Keys) { $row[$line] = [decimal]$data[$line][$i] }
    $row.WorkingCapitalInvestment = -($row.ReceivablesCashChange + $row.InventoryCashChange + $row.PayablesCashChange)
    [pscustomobject]$row
}
$ltm = [ordered]@{ Period = 'LTM' }
foreach ($line in ($data.Keys + 'WorkingCapitalInvestment')) {
    $ltm[$line] = $periods[0].$line + $periods[3].$line - $periods[4].$line
}
$allPeriods = @([pscustomobject]$ltm) + $periods
$allPeriods | Select-Object Period,Revenue,EBIT,NetIncome,ParentNetIncome,DDandA,CashCapex,WorkingCapitalInvestment,SBCorInterimProxy,AcquisitionNetCash,OperatingCashFlow,NetInterestExpense | ConvertTo-Csv -NoTypeInformation

$adjustedEbitda = [decimal]$reportedLtmAdjustedEbitdaInputs[0] + [decimal]$reportedLtmAdjustedEbitdaInputs[1] - [decimal]$reportedLtmAdjustedEbitdaInputs[2]
[pscustomobject]@{
    DilutedSharesProxy = $reportedBasicShares + $observedQuarterlyDilution
    NetDebtPrincipal = $debtPrincipal - $cash
    Liquidity = $cash + $availableAbl
    LtmEbitInterest = [decimal]::Round($ltm.EBIT / $ltm.NetInterestExpense, 2)
    LtmEbitPlusDDandAInterest = [decimal]::Round(($ltm.EBIT + $ltm.DDandA) / $ltm.NetInterestExpense, 2)
    LtmAdjustedEbitdaInterest = [decimal]::Round($adjustedEbitda / $ltm.NetInterestExpense, 2)
    LtmNetDebtToAdjustedEbitda = [decimal]::Round(($debtPrincipal - $cash) / $adjustedEbitda, 2)
    RepurchaseCostPerShare = [decimal]::Round($repurchaseCash / $repurchasedShares, 2)
} | Format-List

$priorCapital = $null
foreach ($year in $yearEndCapital.Keys) {
    $debt, $equity, $periodCash = $yearEndCapital[$year]
    $capital = [decimal]$debt + [decimal]$equity - [decimal]$periodCash
    if ($null -ne $priorCapital) {
        $periodEbit = ($periods | Where-Object Period -eq $year).EBIT
        $return = [decimal]100 * $periodEbit / (($capital + $priorCapital) / 2)
        '{0}: EBIT / average book capital {1:N2}%' -f $year, $return
    }
    $priorCapital = $capital
}
foreach ($observation in $unitInputs) {
    $cashCost = $null
    if ($null -ne $observation.CashCOGS) {
        $cashCost = [decimal]::Round([decimal]$observation.CashCOGS / [decimal]$observation.Tons)
    }
    [pscustomobject]@{
        Period = $observation.Period
        SegmentRevenuePerSteelTon = [decimal]::Round([decimal]$observation.Revenue / [decimal]$observation.Tons)
        CashCOGSPerSteelTon = $cashCost
        SegmentGrossProfitPerSteelTon = [decimal]::Round([decimal]$observation.GrossProfit / [decimal]$observation.Tons)
    }
}
