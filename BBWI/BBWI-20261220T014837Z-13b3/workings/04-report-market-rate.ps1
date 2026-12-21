$ErrorActionPreference = 'Stop'
# Market rate only. Dividend-adjusted month-end values from Digrin's BBWI and SPY price histories.
# December 2026 is partial, so the 60 monthly returns end November 30, 2026.
$treasury = [decimal]0.0498
$equityRiskPremium = [decimal]0.0462
$monthEndPrices = @'
Month,BBWI,SPY
November 2021,65.62,426.08
December 2021,60.95,445.79
January 2022,48.97,422.28
February 2022,46.78,409.82
March 2022,41.90,425.22
April 2022,46.36,387.90
May 2022,35.95,388.78
June 2022,23.72,356.72
July 2022,31.31,389.56
August 2022,33.05,373.67
September 2022,28.86,339.13
October 2022,29.55,366.69
November 2022,37.87,387.07
December 2022,37.55,364.77
January 2023,41,387.71
February 2023,36.59,377.96
March 2023,32.74,391.97
April 2023,31.42,398.24
May 2023,31.55,400.07
June 2023,33.76,426
July 2023,33.36,439.94
August 2023,33.37,432.79
September 2023,30.59,412.26
October 2023,26.84,403.31
November 2023,29.71,440.15
December 2023,39.31,460.25
January 2024,38.85,467.58
February 2024,41.80,491.98
March 2024,45.75,508.07
April 2024,41.54,487.58
May 2024,47.51,512.25
June 2024,35.87,530.32
July 2024,33.76,536.74
August 2024,28.42,549.28
September 2024,29.50,560.82
October 2024,26.22,555.81
November 2024,33.71,588.96
December 2024,36.06,574.79
January 2025,34.98,590.22
February 2025,33.86,582.73
March 2025,28.34,550.26
April 2025,28.52,545.49
May 2025,26.28,579.77
June 2025,28.22,609.57
July 2025,27.28,623.60
August 2025,27.70,636.40
September 2025,24.43,659.07
October 2025,23.21,674.78
November 2025,16.72,676.10
December 2025,19.28,676.64
January 2026,20.94,686.61
February 2026,22.04,680.67
March 2026,18.08,647.06
April 2026,18.83,715.04
May 2026,19.39,752.67
June 2026,22.65,744.92
July 2026,19.70,745.18
August 2026,19.05,765.15
September 2026,15.75,762.63
October 2026,22.53,755.72
November 2026,18.70,733.83
'@ | ConvertFrom-Csv

# This is the sole outcome input.
$outcomeReport = Get-Content -LiteralPath (Join-Path $PSScriptRoot '..\03-refute.md') -Encoding UTF8 -Raw
$outcomeMatch = [regex]::Match($outcomeReport, '(?ms)^## Outcome table\s*\| ID \| Name \| Probability \| Per-share value \|\r?\n[^\r\n]*\r?\n(?<rows>(?:\|[^\r\n]*\r?\n)+)')
if (-not $outcomeMatch.Success) { throw 'Final outcome table not found.' }
$outcomes = foreach ($line in $outcomeMatch.Groups['rows'].Value.Trim() -split '\r?\n') {
    $fields = $line.Trim('|') -split '\s*\|\s*'
    [pscustomobject]@{ Name=$fields[1].Trim(); Probability=[decimal]$fields[2]; Value=[decimal]$fields[3].Trim().TrimStart('$') }
}
$probability = ($outcomes.Probability | Measure-Object -Sum).Sum
$fairValue = [decimal]0
foreach ($outcome in $outcomes) {
    $fairValue += $outcome.Probability * $outcome.Value
}
if ($outcomes.Count -ne 6 -or $probability -ne 1.0) { throw 'Final weights do not reconcile.' }

$returns = for($month=1; $month -lt $monthEndPrices.Count; $month++){
    $previous=$monthEndPrices[$month-1]
    $current=$monthEndPrices[$month]
    [pscustomobject]@{
        BBWI=([decimal]$current.BBWI/[decimal]$previous.BBWI)-1
        Market=([decimal]$current.SPY/[decimal]$previous.SPY)-1
    }
}
[decimal]$stockMean=($returns.BBWI | Measure-Object -Sum).Sum/$returns.Count
[decimal]$marketMean=($returns.Market | Measure-Object -Sum).Sum/$returns.Count
[decimal]$crossProduct=0
[decimal]$marketSquares=0
foreach($observation in $returns){
    $marketDeviation=$observation.Market-$marketMean
    $crossProduct += ($observation.BBWI-$stockMean)*$marketDeviation
    $marketSquares += $marketDeviation*$marketDeviation
}
$beta=$crossProduct/$marketSquares
$marketRate=$treasury+$equityRiskPremium*$beta
$displayMarketRate=[math]::Round($marketRate*200)/200
$outcomes | Format-Table -AutoSize
[pscustomobject]@{
    ProbabilityTotal=$probability
    WeightedValueExact=$fairValue
    ReportWeightedValue=[math]::Round($fairValue)
    MonthlyObservations=$returns.Count
    ObservedBBWIEquityBeta=$beta
    MarketRateExact=$marketRate
    ReportMarketRate=('{0:P1}' -f $displayMarketRate)
} | Format-List

