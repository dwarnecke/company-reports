$ErrorActionPreference = 'Stop'

# USD millions. FY26 Form 10-K and FY27 Q1 Form 10-Q, cash flow and operations.
$periods = [ordered]@{
    FY2024 = @{ Revenue=8027; EBIT=684; NetIncome=2578; DA=284; Capex=157; SBC=1079; CashFlowSBC=1076; Acquisitions=611; CFO=3258; AcquiredAmort=121; AcqCosts=13.6; Litigation=211.5; DebtMarks=0; ContingentPaid=0; WorkingCapital=@(-155,-866,-490,-134,-15,4,385,2180) }
    FY2025 = @{ Revenue=9221; EBIT=1243; NetIncome=1134; DA=343; Capex=247; SBC=1300; CashFlowSBC=1295; Acquisitions=1054; CFO=3716; AcquiredAmort=166; AcqCosts=-110; Litigation=-31; DebtMarks=0; ContingentPaid=0; WorkingCapital=@(-345,191,-555,88,107,51,147,1239) }
    FY2026 = @{ Revenue=11480; EBIT=695; NetIncome=307; DA=855; Capex=440; SBC=1815; CashFlowSBC=1774; Acquisitions=4663; CFO=4553; AcquiredAmort=640; AcqCosts=295; Litigation=16; DebtMarks=562; ContingentPaid=191; WorkingCapital=@(-335,181,-795,-139,43,327,95,1202) }
    Q12026 = @{ Revenue=2474; EBIT=309; NetIncome=334; DA=89; Capex=84; SBC=370; CashFlowSBC=370; Acquisitions=2; CFO=1771; AcquiredAmort=40; AcqCosts=5; Litigation=6; DebtMarks=0; ContingentPaid=121; WorkingCapital=@(1622,125,-82,-33,-2,-210,-53,-522) }
    Q12027 = @{ Revenue=3445; EBIT=96; NetIncome=482; DA=347; Capex=87; SBC=606; CashFlowSBC=596; Acquisitions=624; CFO=1929; AcquiredAmort=283; AcqCosts=55; Litigation=4; DebtMarks=141; ContingentPaid=64; WorkingCapital=@(1586,139,-135,-470,16,-455,-39,-173) }
}
$segments = @(
    @{ Name='Network & AI Security'; FY2026=8354; FY2025=7131; CurrentQuarter=2282; PriorQuarter=1904 }
    @{ Name='Cortex'; FY2026=1920; FY2025=1539; CurrentQuarter=647; PriorQuarter=422 }
    @{ Name='Idira'; FY2026=614; FY2025=0; CurrentQuarter=353; PriorQuarter=0 }
    @{ Name='Corporate & Other'; FY2026=592; FY2025=551; CurrentQuarter=163; PriorQuarter=148 }
)
$balance = [ordered]@{
    FY2023 = @{ Assets=14501.1; Cash=1135.3; Short=1254.7; Long=3047.9 }
    FY2024 = @{ Assets=19990.9; Cash=1535.2; Short=1043.6; Long=4173.2 }
    FY2025 = @{ Assets=23576; Cash=2269; Short=635; Long=5555 }
    FY2026 = @{ Assets=48460; Cash=2514; Short=557; Long=4835 }
    Q12027 = @{ Assets=49110; Cash=2594; Short=461; Long=6080 }
}
$normalizedTaxRate = 0.21
$basicShares = 821
$employeeDilution = 17
$grossNoteShareIncrement = 2
$notePrincipal = 1100
$noteFairValue = 1930
$cappedCallFairValue = 169
$undrawnRevolver = 400
$maximumBaseCommitmentFee = 0.00150
$internalSoftware = @(
    @{ Period='FY2024'; Opening=132.1; Closing=129.2; Amortization=78 }
    @{ Period='FY2025'; Opening=129.2; Closing=167.3; Amortization=83 }
    @{ Period='FY2026'; Opening=167; Closing=266; Amortization=104 }
)
$q4Product = @{ FY2023Full=1578.4; FY2023NineMonths=1071.0; FY2024Full=1603.3; FY2024NineMonths=1122.8 }
$historicConsolidated = @(
    @{ Year=2019; Revenue=2899.6; Product=1096.2; EBIT=-54.1 }
    @{ Year=2020; Revenue=3408.4; Product=1064.2; EBIT=-179.0 }
    @{ Year=2021; Revenue=4256.1; Product=1120.3; EBIT=-304.1 }
    @{ Year=2022; Revenue=5501.5; Product=1363.1; EBIT=-188.8 }
    @{ Year=2023; Revenue=6892.7; Product=1578.4; EBIT=387.3 }
    @{ Year=2024; Revenue=8027; Product=1603; EBIT=684 }
    @{ Year=2025; Revenue=9221; Product=1802; EBIT=1243 }
    @{ Year=2026; Revenue=11480; Product=2280; EBIT=695 }
)

foreach ($period in $periods.Values) {
    $period.WorkingCapital = -($period.WorkingCapital | Measure-Object -Sum).Sum
}
$ttm = @{}
foreach ($metric in $periods.FY2026.Keys) {
    $ttm[$metric] = $periods.FY2026[$metric] + $periods.Q12027[$metric] - $periods.Q12026[$metric]
}
$periods['TTM'] = $ttm
$periodTable = foreach ($name in $periods.Keys) {
    $period = $periods[$name]
    $freeCashFlow = $period.CFO - $period.Capex
    [pscustomobject]@{ Period=$name; Revenue=$period.Revenue; EBIT=$period.EBIT; NetIncome=$period.NetIncome; DA=$period.DA; Capex=$period.Capex; SBC=$period.SBC; WorkingCapital=$period.WorkingCapital; Acquisitions=$period.Acquisitions; ContingentPaid=$period.ContingentPaid; CFO=$period.CFO; FCF=$freeCashFlow; FCFBeforeCashMAndAAfterEquitySBC=$freeCashFlow-$period.CashFlowSBC; MarginPct=[math]::Round(100*$period.EBIT/$period.Revenue,2); AcquiredAmort=$period.AcquiredAmort; AcqCosts=$period.AcqCosts; Litigation=$period.Litigation; DebtMarks=$period.DebtMarks }
}
$periodTable | Format-Table Period,Revenue,EBIT,NetIncome,DA,Capex,SBC,WorkingCapital,Acquisitions,ContingentPaid,AcquiredAmort,AcqCosts,Litigation,DebtMarks -AutoSize | Out-String -Width 180
$periodTable | Format-Table Period,CFO,FCF,FCFBeforeCashMAndAAfterEquitySBC,MarginPct -AutoSize

$segments | ForEach-Object {
    [pscustomobject]@{ Segment=$_.Name; FY2026=$_.FY2026; FY2025=$_.FY2025; TTM=$_.FY2026+$_.CurrentQuarter-$_.PriorQuarter }
} | Format-Table -AutoSize

foreach ($position in $balance.Values) {
    $position.Liquid = $position.Cash + $position.Short + $position.Long
    $position.OperatingAssets = $position.Assets - $position.Liquid
}
$returnPairs = @(@('FY2023','FY2024'),@('FY2024','FY2025'),@('FY2025','FY2026'))
foreach ($pair in $returnPairs) {
    $opening, $closing = $pair
    $avgAssets = ($balance[$opening].OperatingAssets + $balance[$closing].OperatingAssets) / 2
    $afterTaxEbit = $periods[$closing].EBIT * (1 - $normalizedTaxRate)
    '{0} return on average operating-asset proxy: {1:N2}% (denominator {2:N1})' -f $closing,(100*$afterTaxEbit/$avgAssets),$avgAssets
}
$current = $balance.Q12027
'Cash plus short-term investments: {0:N0}' -f ($current.Cash+$current.Short)
'Total liquidity before / with committed revolver: {0:N0} / {1:N0}' -f $current.Liquid,($current.Liquid+$undrawnRevolver)
'Liquidity / note principal: {0:N2}x' -f ($current.Liquid/$notePrincipal)
'Employee-diluted / gross note-inclusive shares: {0:N0} / {1:N0}' -f ($basicShares+$employeeDilution),($basicShares+$employeeDilution+$grossNoteShareIncrement)
'Net financial assets, note fair value and capped call bridge: {0:N0}' -f ($current.Liquid-$noteFairValue+$cappedCallFairValue)
'EBIT / undrawn maximum base fee illustration: {0:N0}x' -f ($ttm.EBIT/($undrawnRevolver*$maximumBaseCommitmentFee))
foreach ($year in $internalSoftware) {
    '{0} implied capitalized software additions before unidentified balance movements: {1:N0}' -f $year.Period,($year.Closing-$year.Opening+$year.Amortization)
}
$product2023 = $q4Product.FY2023Full-$q4Product.FY2023NineMonths
$product2024 = $q4Product.FY2024Full-$q4Product.FY2024NineMonths
'Q4 FY24 product revenue year-over-year: {0:N1}%' -f (100*($product2024/$product2023-1))

$historicConsolidated | ForEach-Object {
    [pscustomobject]@{ Year=$_.Year; Revenue=$_.Revenue; Product=$_.Product; EBIT=$_.EBIT; MarginPct=[math]::Round(100*$_.EBIT/$_.Revenue,2) }
} | Format-Table -AutoSize

$cycleWindows = @(@(2019,2021),@(2023,2025))
foreach ($window in $cycleWindows) {
    $firstYear, $lastYear = $window
    $cycleMargins = $historicConsolidated | Where-Object { $_.Year -ge $firstYear -and $_.Year -le $lastYear } | ForEach-Object { 100 * $_.EBIT / $_.Revenue }
    'FY{0} to FY{1} mean annual GAAP operating margin: {2:N2}%' -f $firstYear,$lastYear,($cycleMargins | Measure-Object -Average).Average
}
