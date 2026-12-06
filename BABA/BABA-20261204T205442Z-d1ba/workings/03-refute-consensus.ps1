param([switch]$Export)

$ErrorActionPreference = 'Stop'
$cnyPerDollar = [decimal]'6.671'
$dilutedAdsBillions = [decimal]'2.43747499525'
$valuationDate = [datetime]'2026-12-04'
$forecasts = @(
    # MarketScreener, Projected Income Statement, CNY millions, retrieved 2026-12-04.
    @{ Start = [datetime]'2026-10-01'; End = [datetime]'2026-12-31'; Sales = 305145; Income = 33788 }
    @{ Start = [datetime]'2027-01-01'; End = [datetime]'2027-03-31'; Sales = 269754; Income = 25364 }
    @{ Start = [datetime]'2027-04-01'; End = [datetime]'2027-06-30'; Sales = 289289; Income = 26634 }
    @{ Start = [datetime]'2027-07-01'; End = [datetime]'2027-09-30'; Sales = 291480; Income = 22658 }
    @{ Start = [datetime]'2027-10-01'; End = [datetime]'2027-12-31'; Sales = 347256; Income = 35718 }
    @{ Start = [datetime]'2028-01-01'; End = [datetime]'2028-03-31'; Sales = 317112; Income = 32648 }
    @{ Start = [datetime]'2028-04-01'; End = [datetime]'2028-06-30'; Sales = 325161; Income = 0 }
    @{ Start = [datetime]'2028-07-01'; End = [datetime]'2028-09-30'; Sales = 321874; Income = 0 }
)
$fiscal2029Sales = [decimal]1419647
$fiscal2029Income = [decimal]176836
$forecasts += @(
    # Use the published full-year total for each missing part, without double counting known quarters.
    @{ Start = [datetime]'2028-10-01'; End = [datetime]'2029-03-31'; Sales = $fiscal2029Sales - $forecasts[6].Sales - $forecasts[7].Sales; Income = 0 }
    @{ Start = [datetime]'2028-04-01'; End = [datetime]'2029-03-31'; Sales = 0; Income = $fiscal2029Income }
)

$annual = Import-Csv (Join-Path $PSScriptRoot '03-refute-annual.csv')
$outcomes = Import-Csv (Join-Path $PSScriptRoot '03-refute-values.csv')
$results = foreach ($period in 1,2) {
    $start = $valuationDate.AddYears($period - 1).AddDays(1)
    $end = $valuationDate.AddYears($period)
    $sales = [decimal]0
    $income = [decimal]0
    foreach ($forecast in $forecasts) {
        if ($forecast.Start -gt $end -or $forecast.End -lt $start) { continue }
        $first = if ($forecast.Start -ge $start) { $forecast.Start } else { $start }
        $last = if ($forecast.End -le $end) { $forecast.End } else { $end }
        $days = [decimal](($last - $first).Days + 1)
        $sourceDays = [decimal](($forecast.End - $forecast.Start).Days + 1)
        $sales += $forecast.Sales * ($days / $sourceDays)
        $income += $forecast.Income * ($days / $sourceDays)
    }
    $revenue = $sales / ($cnyPerDollar * 1000)
    $netIncome = $income / ($cnyPerDollar * 1000)
    $rows = @($annual | Where-Object { [int]$_.Period -eq $period })
    if ($rows.Count -ne 7) { throw "Expected seven going-concern rows for period $period, saw $($rows.Count)." }
    $lead = $rows | Where-Object ID -eq 'A'
    $weightedRevenue = [decimal]0
    $weightedIncome = [decimal]0
    foreach ($row in $rows) {
        $weight = [decimal]($outcomes | Where-Object ID -eq $row.ID).Probability
        $weightedRevenue += $weight * [decimal]$row.Revenue
        $weightedIncome += $weight * [decimal]$row.NI
    }
    $leadRevenue = [decimal]$lead.Revenue
    $leadIncome = [decimal]$lead.NI
    $gap = $netIncome - $leadIncome
    $scale = ($revenue - $leadRevenue) * ($leadIncome / $leadRevenue)
    [pscustomobject]@{
        Period = $period; Start = $start.ToString('yyyy-MM-dd'); End = $end.ToString('yyyy-MM-dd')
        SourcedSalesCnyM = $sales; SourcedIncomeCnyM = $income
        ConsensusRevenue = $revenue; ConsensusIncome = $netIncome; ConsensusEps = $netIncome / $dilutedAdsBillions
        WeightedRevenue = $weightedRevenue; WeightedIncome = $weightedIncome; WeightedEps = $weightedIncome / $dilutedAdsBillions
        LeadingRevenue = $leadRevenue; LeadingIncome = $leadIncome; LeadingEps = $leadIncome / $dilutedAdsBillions
        IncomeGap = $gap; Scale = $scale; UnallocatedBasisAndMargin = $gap - $scale
    }
}
$results | Format-List
if ($Export) {
    $results | Export-Csv (Join-Path $PSScriptRoot '03-refute-consensus.csv') -NoTypeInformation
}
