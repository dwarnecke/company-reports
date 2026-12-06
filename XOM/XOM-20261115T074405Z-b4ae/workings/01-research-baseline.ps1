$ErrorActionPreference = 'Stop'

# ExxonMobil research-stage calculations. All monetary inputs are USD millions.
# Filing inputs are stated here so later stages can change and rerun them.

$fy25 = [ordered]@{
    Revenue = [decimal]332238; NetIncome = [decimal]28844; DA = [decimal]25993
    PPEAdditions = [decimal]28358; WCInvestment = [decimal]7728
    CashCapex = [decimal]28997; NetBorrowing = [decimal]53
}
$ytd26 = [ordered]@{
    Revenue = [decimal]314319; NetIncome = [decimal]34121; DA = [decimal]22263
    PPEAdditions = [decimal]20175; WCInvestment = [decimal]1641
    CashCapex = [decimal]19976; NetBorrowing = [decimal]-8326
}
$ytd25 = [ordered]@{
    Revenue = [decimal]249930; NetIncome = [decimal]22343; DA = [decimal]18278
    PPEAdditions = [decimal]20908; WCInvestment = [decimal]5000
    CashCapex = [decimal]21134; NetBorrowing = [decimal]-1713
}

$history = @(
    [ordered]@{ Year=2021; Revenue=[decimal]285640; NetIncome=[decimal]23040; DA=[decimal]20607; Capex=[decimal]12076; WCInvestment=[decimal]-4162; SBC=[decimal]612 },
    [ordered]@{ Year=2022; Revenue=[decimal]413680; NetIncome=[decimal]55740; DA=[decimal]24040; Capex=[decimal]18407; WCInvestment=[decimal]194; SBC=[decimal]648 },
    [ordered]@{ Year=2023; Revenue=[decimal]344582; NetIncome=[decimal]36010; DA=[decimal]20641; Capex=[decimal]21919; WCInvestment=[decimal]4255; SBC=[decimal]611 },
    # 2024 and 2025 compensation expense is disclosed only to the nearest $0.1 billion.
    [ordered]@{ Year=2024; Revenue=[decimal]349585; NetIncome=[decimal]33680; DA=[decimal]23442; Capex=[decimal]24306; WCInvestment=[decimal]1826; SBC=[decimal]800 },
    [ordered]@{ Year=2025; Revenue=[decimal]332238; NetIncome=[decimal]28844; DA=[decimal]25993; Capex=[decimal]28358; WCInvestment=[decimal]7728; SBC=[decimal]1000 }
)

$segments = @(
    [ordered]@{ Name='Upstream'; Revenue25=[decimal]107151; Revenue24=[decimal]110746; Income25=[decimal]21354; Income24=[decimal]25390; Assets25=[decimal]287571; Units25=[decimal]4736; UnitScale='thousand boe/day' },
    [ordered]@{ Name='Energy Products'; Revenue25=[decimal]291616; Revenue24=[decimal]311034; Income25=[decimal]7423; Income24=[decimal]4033; Assets25=[decimal]79917; Units25=[decimal]5593; UnitScale='thousand barrels/day sales' },
    [ordered]@{ Name='Chemical Products'; Revenue25=[decimal]32982; Revenue24=[decimal]34911; Income25=[decimal]800; Income24=[decimal]2577; Assets25=[decimal]35356; Units25=[decimal]21303; UnitScale='thousand metric tonnes/year' },
    [ordered]@{ Name='Specialty Products'; Revenue25=[decimal]20460; Revenue24=[decimal]21400; Income25=[decimal]2857; Income24=[decimal]3052; Assets25=[decimal]10981; Units25=[decimal]7791; UnitScale='thousand metric tonnes/year' }
)

$oneOffs = @(
    [ordered]@{ Period='4Q25'; Impairment=[decimal]-1700; SaleGain=[decimal]720; Tax=[decimal]288; Restructuring=[decimal]-64; Other=[decimal]0 },
    [ordered]@{ Period='9M26'; Impairment=[decimal]-1079; SaleGain=[decimal]675; Tax=[decimal]0; Restructuring=[decimal]0; Other=[decimal]-2491 }
)
$identifiedHistory = @(
    [ordered]@{ Year=2021; Impairment=[decimal]-752; SaleGain=[decimal]1081; Tax=[decimal]0; RestructuringOrSeverance=[decimal]-52; Other=[decimal]-250; Total=[decimal]27 },
    [ordered]@{ Year=2022; Impairment=[decimal]-4202; SaleGain=[decimal]886; Tax=[decimal]-1501; RestructuringOrSeverance=[decimal]0; Other=[decimal]1456; Total=[decimal]-3361 },
    [ordered]@{ Year=2023; Impairment=[decimal]-3040; SaleGain=[decimal]305; Tax=[decimal]348; RestructuringOrSeverance=[decimal]0; Other=[decimal]-175; Total=[decimal]-2562 },
    [ordered]@{ Year=2024; Impairment=[decimal]-608; SaleGain=[decimal]415; Tax=[decimal]409; RestructuringOrSeverance=[decimal]0; Other=[decimal]0; Total=[decimal]216 },
    [ordered]@{ Year=2025; Impairment=[decimal]-1855; SaleGain=[decimal]720; Tax=[decimal]288; RestructuringOrSeverance=[decimal]-419; Other=[decimal]0; Total=[decimal]-1265 }
)

$cashSep26 = [decimal]12153
$minimumOperatingCash = [decimal]8000
$sharesOutstandingMillions = [decimal]4079.222444
$xomLiquidsMbd2025 = [decimal]3.329
$worldLiquidsMbd2025 = [decimal]106.29
$provedReservesMillionBoe2025 = [decimal]19311
$productionThousandBoePerDay2025 = [decimal]4736
$peerProduction = [ordered]@{
    ExxonMobil=[decimal]4.736; Chevron=[decimal]3.7; Shell=[decimal]2.932
    BP=[decimal]2.3; TotalEnergies=[decimal]2.529
}
$capitalReturns = @(
    [ordered]@{ Year=2021; Dividends=[decimal]14924; Buybacks=[decimal]155 },
    [ordered]@{ Year=2022; Dividends=[decimal]14939; Buybacks=[decimal]15155 },
    [ordered]@{ Year=2023; Dividends=[decimal]14941; Buybacks=[decimal]17748 },
    [ordered]@{ Year=2024; Dividends=[decimal]16704; Buybacks=[decimal]19629 },
    [ordered]@{ Year=2025; Dividends=[decimal]17231; Buybacks=[decimal]20273 }
)

function Pct([decimal]$numerator, [decimal]$denominator) {
    return [decimal]100 * $numerator / $denominator
}

Write-Output 'TTM bridge (USD millions)'
$ttm = [ordered]@{}
foreach ($line in @('Revenue','NetIncome','DA','PPEAdditions','WCInvestment','CashCapex','NetBorrowing')) {
    $ttm[$line] = $fy25[$line] + $ytd26[$line] - $ytd25[$line]
    Write-Output ("{0,-16} FY25 {1,9:N0} + 9M26 {2,9:N0} - 9M25 {3,9:N0} = {4,9:N0}" -f $line,$fy25[$line],$ytd26[$line],$ytd25[$line],$ttm[$line])
}

$otherReinvestmentFY25 = $fy25.CashCapex - $fy25.PPEAdditions
$otherReinvestmentYTD26 = $ytd26.CashCapex - $ytd26.PPEAdditions
$otherReinvestmentYTD25 = $ytd25.CashCapex - $ytd25.PPEAdditions
$ttmOtherReinvestment = $otherReinvestmentFY25 + $otherReinvestmentYTD26 - $otherReinvestmentYTD25
$ownerCashFlow = $ttm.NetIncome + $ttm.DA - $ttm.PPEAdditions - $ttm.WCInvestment - $ttmOtherReinvestment + $ttm.NetBorrowing
$ownerCashFlowFY25 = $fy25.NetIncome + $fy25.DA - $fy25.PPEAdditions - $fy25.WCInvestment - $otherReinvestmentFY25 + $fy25.NetBorrowing
$ownerCashFlowYTD26 = $ytd26.NetIncome + $ytd26.DA - $ytd26.PPEAdditions - $ytd26.WCInvestment - $otherReinvestmentYTD26 + $ytd26.NetBorrowing
$ownerCashFlowYTD25 = $ytd25.NetIncome + $ytd25.DA - $ytd25.PPEAdditions - $ytd25.WCInvestment - $otherReinvestmentYTD25 + $ytd25.NetBorrowing
Write-Output ("Other reinvest.  FY25 {0:N0} + 9M26 {1:N0} - 9M25 {2:N0} = {3:N0}" -f $otherReinvestmentFY25,$otherReinvestmentYTD26,$otherReinvestmentYTD25,$ttmOtherReinvestment)
Write-Output ("Raw owner cash flow = NI {0:N0} + D&A {1:N0} - PP&E {2:N0} - WC {3:N0} - other {4:N0} + net borrowing {5:N0} = {6:N0}" -f $ttm.NetIncome,$ttm.DA,$ttm.PPEAdditions,$ttm.WCInvestment,$ttmOtherReinvestment,$ttm.NetBorrowing,$ownerCashFlow)
Write-Output ("Owner-CF TTM check = FY25 {0:N0} + 9M26 {1:N0} - 9M25 {2:N0} = {3:N0}" -f $ownerCashFlowFY25,$ownerCashFlowYTD26,$ownerCashFlowYTD25,($ownerCashFlowFY25+$ownerCashFlowYTD26-$ownerCashFlowYTD25))
Write-Output ("Raw owner cash flow per Sep. 30 shares = USD {0:N2}" -f ($ownerCashFlow / $sharesOutstandingMillions))

Write-Output "`nFive-year ratios"
foreach ($row in $history) {
    Write-Output ("{0}: margin {1:N3}%; capex/revenue {2:N3}%; D&A/revenue {3:N3}%; WC investment/revenue {4:N3}%; SBC/revenue {5:N3}%" -f $row.Year,(Pct $row.NetIncome $row.Revenue),(Pct $row.Capex $row.Revenue),(Pct $row.DA $row.Revenue),(Pct $row.WCInvestment $row.Revenue),(Pct $row.SBC $row.Revenue))
}

Write-Output "`nSegment checks and unit economics"
foreach ($s in $segments) {
    $incomePerUnit = if ($s.Name -in @('Upstream','Energy Products')) {
        # USD million / (thousand units/day * 365) = USD per unit * 1000; divide by 1000.
        $s.Income25 * [decimal]1000 / ($s.Units25 * [decimal]365)
    } else {
        # USD million / thousand tonnes = USD per tonne * 1000; divide by 1000.
        $s.Income25 * [decimal]1000 / $s.Units25
    }
    Write-Output ("{0}: 2025 revenue {1:N0}; income {2:N0}; income/unit USD {3:N2}; income/ending assets {4:N2}%" -f $s.Name,$s.Revenue25,$s.Income25,$incomePerUnit,(Pct $s.Income25 $s.Assets25))
}
$segmentRevenue25 = ($segments | ForEach-Object { $_.Revenue25 } | Measure-Object -Sum).Sum
$segmentRevenue24 = ($segments | ForEach-Object { $_.Revenue24 } | Measure-Object -Sum).Sum
$segmentIncome25 = ($segments | ForEach-Object { $_.Income25 } | Measure-Object -Sum).Sum
$segmentIncome24 = ($segments | ForEach-Object { $_.Income24 } | Measure-Object -Sum).Sum
Write-Output ("2025 segment totals: revenue {0:N0}; income {1:N0}" -f $segmentRevenue25,$segmentIncome25)
Write-Output ("2024 segment totals: revenue {0:N0}; income {1:N0}" -f $segmentRevenue24,$segmentIncome24)

Write-Output "`nIdentified TTM one-offs (USD millions; earnings sign)"
$ttmOneOff = [ordered]@{ Impairment=[decimal]0; SaleGain=[decimal]0; Tax=[decimal]0; Restructuring=[decimal]0; Other=[decimal]0 }
foreach ($r in $oneOffs) {
    foreach ($line in @('Impairment','SaleGain','Tax','Restructuring','Other')) { $ttmOneOff[$line] += $r[$line] }
}
$ttmOneOffTotal = [decimal]0
foreach ($line in $ttmOneOff.Keys) { $ttmOneOffTotal += $ttmOneOff[$line]; Write-Output ("{0,-16} {1,8:N0}" -f $line,$ttmOneOff[$line]) }
Write-Output ("Total identified {0,8:N0}" -f $ttmOneOffTotal)
$ttmNetIncomeExcludingIdentified = $ttm.NetIncome - $ttmOneOffTotal
Write-Output ("TTM net income excluding identified items = {0:N0} - ({1:N0}) = {2:N0}" -f $ttm.NetIncome,$ttmOneOffTotal,$ttmNetIncomeExcludingIdentified)
$ownerCashFlowExcludingIdentified = $ownerCashFlow - $ttmOneOffTotal
Write-Output ("TTM owner cash flow excluding identified items = {0:N0} - ({1:N0}) = {2:N0}; per Sep. 30 share USD {3:N2}" -f $ownerCashFlow,$ttmOneOffTotal,$ownerCashFlowExcludingIdentified,($ownerCashFlowExcludingIdentified / $sharesOutstandingMillions))
Write-Output 'Five-year identified-item history (earnings sign)'
foreach ($r in $identifiedHistory) {
    Write-Output ("{0}: impairment {1:N0}; sale {2:N0}; tax {3:N0}; restructuring/severance {4:N0}; other {5:N0}; company total {6:N0}" -f $r.Year,$r.Impairment,$r.SaleGain,$r.Tax,$r.RestructuringOrSeverance,$r.Other,$r.Total)
}

$excessCash = $cashSep26 - $minimumOperatingCash
Write-Output "`nBalance-sheet and share calculations"
Write-Output ("Excess cash judgment = Sep. 30 cash {0:N0} - minimum operating cash {1:N0} = {2:N0}" -f $cashSep26,$minimumOperatingCash,$excessCash)
Write-Output ("Sep. 30 shares outstanding = {0:N6} million" -f $sharesOutstandingMillions)

Write-Output "`nIndustry scale calculations"
$liquidsShare = Pct $xomLiquidsMbd2025 $worldLiquidsMbd2025
$reserveLifeYears = $provedReservesMillionBoe2025 / (($productionThousandBoePerDay2025 / [decimal]1000) * [decimal]365)
$peerProductionTotal = ($peerProduction.Values | Measure-Object -Sum).Sum
Write-Output ("Approximate share of 2025 world liquids = {0:N3} / {1:N2} = {2:N2}%" -f $xomLiquidsMbd2025,$worldLiquidsMbd2025,$liquidsShare)
Write-Output ("Proved-reserve life at 2025 production = {0:N0} / ({1:N3} x 365) = {2:N2} years" -f $provedReservesMillionBoe2025,($productionThousandBoePerDay2025/[decimal]1000),$reserveLifeYears)
Write-Output ("Selected five-IOC production total = {0:N3} million boe/day; ExxonMobil share = {1:N2}%" -f $peerProductionTotal,(Pct $peerProduction.ExxonMobil $peerProductionTotal))

Write-Output "`nCapital returned, 2021-2025"
$dividendTotal = ($capitalReturns | ForEach-Object { $_.Dividends } | Measure-Object -Sum).Sum
$buybackTotal = ($capitalReturns | ForEach-Object { $_.Buybacks } | Measure-Object -Sum).Sum
Write-Output ("Dividends {0:N0}; share repurchases {1:N0}; total {2:N0}" -f $dividendTotal,$buybackTotal,($dividendTotal+$buybackTotal))
