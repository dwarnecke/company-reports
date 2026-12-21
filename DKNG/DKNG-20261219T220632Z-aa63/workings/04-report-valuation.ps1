$ErrorActionPreference = 'Stop'
$marketRate = 0.110d
$close = 17.05d
$sessionDate = [datetime]'2026-12-18'
$outcomes = Get-Content -LiteralPath (Join-Path $PSScriptRoot '03-refute-outcomes-verified.json') -Raw | ConvertFrom-Json
$review = Get-Content -LiteralPath (Join-Path $PSScriptRoot '03-refute-results.json') -Raw | ConvertFrom-Json

function Get-WeightedValue($rows) {
    $value = 0d
    foreach ($row in $rows) {
        $value += [decimal]$row.probability * [decimal]$row.fair_value
    }
    return $value
}

$known = @(@{probability=.5d; fair_value=8d}, @{probability=.5d; fair_value=12d})
if ((Get-WeightedValue $known) -ne 10d) { throw 'Weighted-value check failed.' }

[pscustomobject]@{
    MarketRate = $marketRate
    WeightedFairValue = Get-WeightedValue $outcomes
    RangeLow = ($outcomes.fair_value | Measure-Object -Minimum).Minimum
    RangeHigh = ($outcomes.fair_value | Measure-Object -Maximum).Maximum
    RegularSessionClose = $close
    SessionDate = $sessionDate.ToString('yyyy-MM-dd')
} | Format-List

function Format-PerShare([decimal]$value) {
    if ($value -lt 5d) { return ('\${0:F2}' -f $value) }
    return ('\${0:F0}' -f $value)
}

$table = for ($index = 0; $index -lt $outcomes.Count; $index++) {
    $case = $outcomes[$index]
    $runs = $review.Comparison[$index]
    $final = $review.Final.Rows[$index]
    if ($case.name -cne $final.Name -or [decimal]$case.probability -ne [decimal]$final.P -or [decimal]$case.fair_value -ne [math]::Round([decimal]$runs.Final, 2)) { throw 'Source outcomes do not match.' }
    [pscustomobject]@{
        Name = $case.name
        Probability = ([decimal]$case.probability).ToString('P0')
        Value = Format-PerShare $case.fair_value
        Minus = Format-PerShare $runs.Minus
        Plus = Format-PerShare $runs.Plus
        NoBorrowing = Format-PerShare $runs.NoDebt
        PrefadeRatios = Format-PerShare $runs.Frozen
        YearTenRevenue = if ($final.Rows) { ([decimal]$final.Rows[9].Sales / 1000d).ToString('F2') }
    }
}
$table | Format-Table -AutoSize
