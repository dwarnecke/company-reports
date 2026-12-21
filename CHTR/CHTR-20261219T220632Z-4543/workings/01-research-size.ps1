$ErrorActionPreference = 'Stop'
# Charter 2025 Exhibit 99.2, Q3 2026 10-Q Note 2 and 2026 release customer tables.
# Customers in millions. Multiplying millions by monthly dollars and 12 / 1000 gives USD billions.
$annualCombined25 = [decimal]67.359
$nineMonthsCurrent = [decimal]49.720
$nineMonthsPrior = [decimal]50.615
$companyFixedToday = [decimal]34.314
$marketFixedToday = [decimal]138
$marketPriceToday = [decimal]65
$resInternetQuarterRevenue = [decimal]7.097
$mobileQuarterRevenue = [decimal]1.158
$resInternetQuarterStart = [decimal]32.517
$resInternetQuarterEnd = [decimal]32.289
$resMobileQuarterStart = [decimal]12.503
$resMobileQuarterEnd = [decimal]12.992
$historicRevenue = @([decimal]45.764,[decimal]54.607,[decimal]55.085,[decimal]54.774)
$defaultProbability = [decimal]0.05
$cases = @(
    @{ ID='A'; Probability=[decimal]0.35; FixedExtra10=[decimal]2.3; MarketFixed10=[decimal]151; MarketPrice10=[decimal]80
       P5=@(34,78,22,31,11,100,[decimal]12.4,[decimal]7.1); P10=@(37,87,28,32,[decimal]8.5,104,15,[decimal]7.1) }
    @{ ID='B'; Probability=[decimal]0.45; FixedExtra10=[decimal]2; MarketFixed10=[decimal]151; MarketPrice10=[decimal]76
       P5=@([decimal]28.8,74,20,30,[decimal]10.2,99,12,[decimal]7.1); P10=@([decimal]26.5,80,23,31,[decimal]7.8,103,[decimal]13.4,7) }
    @{ ID='C'; Probability=[decimal]0.15; FixedExtra10=[decimal]1.8; MarketFixed10=[decimal]152; MarketPrice10=[decimal]69
       P5=@(26,69,18,28,10,97,[decimal]11.8,7); P10=@(21,72,20,28,[decimal]7.6,100,13,7) }
)
function Get-GrowthRate {
    param([decimal]$Start, [decimal]$End, [int]$Years)
    $lower = [decimal]-0.99
    $upper = [decimal]2
    for ($step = 0; $step -lt 65; $step++) {
        $rate = ($lower + $upper) / 2
        $value = $Start
        for ($year = 0; $year -lt $Years; $year++) { $value *= 1 + $rate }
        if ($value -lt $End) { $lower = $rate } else { $upper = $rate }
    }
    ($lower + $upper) / 2
}
function Get-Size {
    param([decimal[]]$Inputs)
    $internet = $Inputs[0] * $Inputs[1] * 12 / 1000
    $mobile = $Inputs[2] * $Inputs[3] * 12 / 1000
    $video = $Inputs[4] * $Inputs[5] * 12 / 1000
    @{ Internet=$internet; Mobile=$mobile; Video=$video; Total=$internet+$mobile+$video+$Inputs[6]+$Inputs[7] }
}
if ([decimal]::Round((Get-GrowthRate 100 121 2), 10) -ne [decimal]0.10) { throw 'Known CAGR check failed.' }
$base = $annualCombined25 + $nineMonthsCurrent - $nineMonthsPrior
'Combined TTM revenue USD {0:F3}bn. Today: {1}m market lines, USD {2:F2}bn, share {3:F2}%.' -f $base, $marketFixedToday, ($marketFixedToday*$marketPriceToday*12/1000), ($companyFixedToday/$marketFixedToday*100)
'Monthly residential Internet revenue per subscriber USD {0:F2}; mobile per line USD {1:F2}' -f ($resInternetQuarterRevenue*1000/3/(($resInternetQuarterStart+$resInternetQuarterEnd)/2)), ($mobileQuarterRevenue*1000/3/(($resMobileQuarterStart+$resMobileQuarterEnd)/2))
'Legacy 2019-25 CAGR {0:F2}%; 2023-25 {1:F2}%; FY25 YoY {2:F2}%; combined 9M YoY {3:F2}%.' -f ((Get-GrowthRate $historicRevenue[0] $historicRevenue[3] 6)*100), ((Get-GrowthRate $historicRevenue[1] $historicRevenue[3] 2)*100), ((Get-GrowthRate $historicRevenue[2] $historicRevenue[3] 1)*100), ((Get-GrowthRate $nineMonthsPrior $nineMonthsCurrent 1)*100)
'| ID | P5 USD bn | P10 USD bn | P5 CAGR | P10 CAGR | P10 US market lines (m) | P10 market USD bn | P10 company fixed lines (m) | P10 line share |'
'|---|---:|---:|---:|---:|---:|---:|---:|---:|'
$probability = $defaultProbability
foreach ($case in $cases) {
    $fifth = Get-Size $case.P5
    $tenth = Get-Size $case.P10
    $fixed10 = [decimal]$case.P10[0] + $case.FixedExtra10
    $marketRevenue10 = $case.MarketFixed10 * $case.MarketPrice10 * 12 / 1000
    $probability += $case.Probability
    '| {0} | {1:F3} | {2:F3} | {3:F2}% | {4:F2}% | {5} | {6:F2} | {7:F1} | {8:F2}% |' -f $case.ID, $fifth.Total, $tenth.Total, ((Get-GrowthRate $base $fifth.Total 5)*100), ((Get-GrowthRate $base $tenth.Total 10)*100), $case.MarketFixed10, $marketRevenue10, $fixed10, ($fixed10/$case.MarketFixed10*100)
}
if ($probability -ne [decimal]1) { throw 'Probabilities must sum to exactly one.' }
'Probability sum: {0:F2}' -f $probability
