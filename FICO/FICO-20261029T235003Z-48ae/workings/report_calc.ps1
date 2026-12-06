$p = @([decimal]0.29, [decimal]0.24, [decimal]0.18, [decimal]0.24, [decimal]0.05)
$v = @([decimal]684.343417, [decimal]557.689285, [decimal]299.960416, [decimal]163.334927, [decimal]0)
$low = @([decimal]825.68, [decimal]661.48, [decimal]353.22, [decimal]182.36, [decimal]0)
$high = @([decimal]585.94, [decimal]483.37, [decimal]262.20, [decimal]148.89, [decimal]0)

$weighted = [decimal]0
$weightedLow = [decimal]0
$weightedHigh = [decimal]0
for ($i = 0; $i -lt $p.Count; $i++) {
    $weighted += $p[$i] * $v[$i]
    $weightedLow += $p[$i] * $low[$i]
    $weightedHigh += $p[$i] * $high[$i]
}

$known = [decimal]100 * [decimal]1.10 * [decimal]1.10
$quote = [decimal]709.18
$upper = $v[0]

[pscustomobject]@{
    KnownTest = $known
    ProbabilityTotal = ($p | Measure-Object -Sum).Sum
    WeightedValue = $weighted
    WeightedMinus100bp = $weightedLow
    WeightedPlus100bp = $weightedHigh
    QuoteMinusWeighted = $quote - $weighted
    QuoteMinusUpperOutcome = $quote - $upper
    RetrievalTime = (Get-Date).ToString('yyyy-MM-dd HH:mm:ss zzz')
} | Format-List
