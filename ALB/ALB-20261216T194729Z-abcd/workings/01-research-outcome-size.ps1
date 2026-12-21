# Scenario judgments in 2026 USD. LCE volumes in thousands of metric tonnes.
# Revenue is in billions. FY2026 starting revenue approximates the post-Ketjen TTM.
$baseRevenue = [decimal]5.75
$currentMarket = [decimal]2080
$currentCompany = [decimal]230
$currentBenchmark = [decimal]12.00
$realization = [decimal]0.95
$otherRevenue = @([decimal]1.90,[decimal]2.30)
$rows = @(
  [pscustomobject]@{ID='A1'; Probability=[decimal]0.45; Price=[decimal]15; V5=345; V10=470; Market=3800}
  [pscustomobject]@{ID='A2'; Probability=[decimal]0.20; Price=[decimal]10.5; V5=280; V10=345; Market=2900}
  [pscustomobject]@{ID='A3'; Probability=[decimal]0.15; Price=[decimal]22; V5=375; V10=550; Market=4500}
  [pscustomobject]@{ID='A4'; Probability=[decimal]0.08; Price=[decimal]15; V5=295; V10=350; Market=3800}
  [pscustomobject]@{ID='A5'; Probability=[decimal]0.05; Price=[decimal]15; V5=350; V10=550; Market=3800}
  [pscustomobject]@{ID='A6'; Probability=[decimal]0.05; Price=[decimal]15; V5=310; V10=390; Market=3800}
  [pscustomobject]@{ID='A7'; Probability=[decimal]0.02; Price=$null; V5=$null; V10=$null; Market=$null}
)
# Historical sales and cycle inputs, not scenario targets.
$fy2018 = [decimal]3.374950
$fy2020 = [decimal]3.128909
$fy2022 = [decimal]7.320104
$fy2023 = [decimal]9.617203
$fy2025 = [decimal]5.142733
$lithium2022 = [decimal]119
$factorLiToLce = [decimal]5.323
$industryCycles = @(
  [pscustomobject]@{Start=2018; End=2020; QtStart=[decimal]49.1; QtEnd=[decimal]56; PriceStart=[decimal]17; PriceEnd=[decimal]8; WAStart=[decimal]1.8; WAEnd=[decimal]0.8}
  [pscustomobject]@{Start=2022; End=2025; QtStart=[decimal]142; QtEnd=[decimal]263; PriceStart=[decimal]63.7; PriceEnd=[decimal]9; WAStart=[decimal]21.5; WAEnd=[decimal]4.3}
)
function Get-AnnualGrowth([decimal]$Start, [decimal]$End, [int]$Periods) {
  $low = [decimal]0
  $high = [decimal]3
  for ($iteration = 0; $iteration -lt 70; $iteration++) {
    $rate = ($low + $high) / 2
    $factor = [decimal]1
    for ($period = 1; $period -le $Periods; $period++) { $factor *= $rate }
    if ($Start * $factor -lt $End) { $low = $rate } else { $high = $rate }
  }
  return (($low + $high) / 2 - 1)
}
if ([decimal]::Round((Get-AnnualGrowth 100 121 2), 12) -ne [decimal]0.10) { throw 'Known decimal CAGR failed' }
$probability = [decimal]0
foreach ($row in $rows) { $probability += $row.Probability }
if ($probability -ne [decimal]1) { throw 'Probabilities must sum to 1' }
"Current share {0:P2}; spot-equivalent industry turnover {1:F2} USD bn" -f ($currentCompany/$currentMarket), ($currentMarket*$currentBenchmark/1000)
'ID | Revenue P5/P10 | CAGR 0-5/0-10/5-10 | P10 market USD bn | P10 share'
foreach ($row in $rows.Where({$null -ne $_.Price})) {
  $r5 = [decimal]$row.V5 * $row.Price * $realization / 1000 + $otherRevenue[0]
  $r10 = [decimal]$row.V10 * $row.Price * $realization / 1000 + $otherRevenue[1]
  $c5 = Get-AnnualGrowth $baseRevenue $r5 5
  $c10 = Get-AnnualGrowth $baseRevenue $r10 10
  $c510 = Get-AnnualGrowth $r5 $r10 5
  '{0} | {1:F3}/{2:F3} | {3:P1}/{4:P1}/{5:P1} | {6:F2} | {7:P1}' -f $row.ID,$r5,$r10,$c5,$c10,$c510,([decimal]$row.Market*$row.Price/1000),([decimal]$row.V10/$row.Market)
}
"Probability sum: $probability"
"FY2018–25 sales CAGR: {0:P2}; FY2020-25: {1:P2}; FY2022-25: {2:P2}; FY2023-25: {3:P2}; 2022-26 volume: {4:P2}" -f (Get-AnnualGrowth $fy2018 $fy2025 7),(Get-AnnualGrowth $fy2020 $fy2025 5),(Get-AnnualGrowth $fy2022 $fy2025 3),(Get-AnnualGrowth $fy2023 $fy2025 2),(Get-AnnualGrowth $lithium2022 $currentCompany 4)
foreach ($cycle in $industryCycles) {
  $peak = $cycle.QtStart * $cycle.PriceStart * $factorLiToLce / 1000
  $trough = $cycle.QtEnd * $cycle.PriceEnd * $factorLiToLce / 1000
  '{0}-{1} turnover proxy USD bn: {2:F2} to {3:F2}, change {4:P1}; WA turnover change {5:P1}; price change {6:P1}' -f $cycle.Start,$cycle.End,$peak,$trough,($trough/$peak-1),($cycle.WAEnd/$cycle.WAStart-1),($cycle.PriceEnd/$cycle.PriceStart-1)
}

