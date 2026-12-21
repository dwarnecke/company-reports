$OutcomeFile = '..\03-refute.md'
$ResearchFile = '..\01-research.md'
$TreasuryYield = [decimal]'0.0498'
$ImpliedEquityPremium = [decimal]'0.0462'
$CompanyEquityBeta = [decimal]'1.84' # QDD Research, five years, December 2026 NTLA report

$rounding = [MidpointRounding]::AwayFromZero
$outcomePattern = '^\| [A-F] \| (?<name>[^|]+) \| (?<probability>0\.\d{2}) \| \$(?<value>\d+\.\d{2}) \|$'
$outcomes = foreach ($line in Get-Content -Encoding UTF8 -LiteralPath $OutcomeFile) {
    if ($line -match $outcomePattern) {
        [pscustomobject]@{
            Name = $Matches.name.Trim()
            Probability = [decimal]$Matches.probability
            Value = [decimal]$Matches.value
        }
    }
}

$probabilityTotal = [decimal]0
$weightedFairValue = [decimal]0
foreach ($outcome in $outcomes) {
    $probabilityTotal += $outcome.Probability
    $weightedFairValue += $outcome.Probability * $outcome.Value
}
if ($outcomes.Count -ne 6 -or $probabilityTotal -ne 1) {
    throw 'The final outcome rows must contain six outcomes with probabilities totaling one.'
}

$marketReturn = $TreasuryYield + $CompanyEquityBeta * $ImpliedEquityPremium
$roundedMarketReturn = [decimal]::Round($marketReturn * 200, 0, $rounding) / 2
$research = Get-Content -Encoding UTF8 -LiteralPath $ResearchFile
$annualRevenue = ($research | Where-Object { $_ -match '^\| Revenue \|' } | Select-Object -First 1).Split('|')
$annualOperatingIncome = ($research | Where-Object { $_ -match '^\| Operating income \(loss\) \|' } | Select-Object -First 1).Split('|')
$latestRevenue = [decimal]$annualRevenue[3]
$priorRevenue = [decimal]$annualRevenue[4]
$latestOperatingIncome = [decimal]($annualOperatingIncome[3].Replace([char]0x2212, '-'))

$outcomes | Format-Table -AutoSize | Out-String | Write-Output
[pscustomobject]@{
    ProbabilityTotal = $probabilityTotal
    WeightedFairValue = $weightedFairValue
    ReportWeightedFairValue = [decimal]::Round($weightedFairValue, 0, $rounding)
    DiscountRatePercent = 100 * ($TreasuryYield + $ImpliedEquityPremium)
    MarketReturnPercent = 100 * $marketReturn
    ReportMarketReturnPercent = $roundedMarketReturn
    SegmentRevenueGrowthPercent = 100 * ($latestRevenue / $priorRevenue - 1)
    SegmentOperatingMarginPercent = 100 * $latestOperatingIncome / $latestRevenue
} | Format-List | Out-String | Write-Output
