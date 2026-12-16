$ErrorActionPreference = 'Stop'

# December 14 S&P Global fiscal-year consensus from Simply Wall St, USD billions.
$consensus = @{
    Revenue = @(79.3,88.2,97.2)
    Earnings = @(12.2,14.2,16.5)
    PublishedEPS = @(26.59,31.67,37.83)
    NineMonthRevenue = 58.640
    NineMonthEarnings = 9.429
}
$asOf = [datetime]'2026-12-15'
[decimal]$shares = 0.458994174
[decimal]$discountRate = 0.0484 + [decimal]0.0462
[decimal]$growth = 0.030
$openingHistorical = @{
    Equity = 20.659; CurrentIndustrialDebt = 0.032; LongIndustrialDebt = 10.669
    IndustrialCash = 6.633; LiquidSecurities = 1.223; MinimumCash = 3
    ClosingCapital = 25.263; Ebit = 14.338; Tax = 0.230
}

function Sum-Decimal($values) {
    [decimal]$sum = 0
    foreach ($value in $values) { $sum += [decimal]$value }
    $sum
}

function Round-Value([decimal]$value) { [math]::Round($value,2,[midpointrounding]::AwayFromZero) }

$values = Import-Csv -LiteralPath (Join-Path $PSScriptRoot '03-refute-values.csv')
$schedule = Import-Csv -LiteralPath (Join-Path $PSScriptRoot '03-refute-schedules.csv')
$terminal = Import-Csv -LiteralPath (Join-Path $PSScriptRoot '03-refute-terminal.csv')
$model = Import-Csv -LiteralPath (Join-Path $PSScriptRoot '02-model-values.csv')

$rawRows = for ($period = 1; $period -le 2; $period++) {
    $end = $asOf.AddYears($period)
    $from = $end.AddYears(-1)
    $priorDays = if ($period -eq 1) { 92 } else { 365 }
    $daysInYear = if ([datetime]::IsLeapYear($end.Year)) { 366 } else { 365 }
    $before = [decimal]([datetime]::DaysInMonth($from.Year,$from.Month) - $from.Day)
    $weightPrior = $before / $priorDays
    $weightCurrent = 1 - $before / $daysInYear
    $priorRevenue = [decimal]$consensus.Revenue[$period-1]
    $priorEarnings = [decimal]$consensus.Earnings[$period-1]
    if ($period -eq 1) {
        $priorRevenue -= [decimal]$consensus.NineMonthRevenue
        $priorEarnings -= [decimal]$consensus.NineMonthEarnings
    }
    $snpRevenue = $priorRevenue * $weightPrior + [decimal]$consensus.Revenue[$period] * $weightCurrent
    $snpEarnings = $priorEarnings * $weightPrior + [decimal]$consensus.Earnings[$period] * $weightCurrent
    $a = $schedule | Where-Object { $_.ID -eq 'A' -and $_.Period -eq $period }
    $weighted = @(
        foreach ($v in $values) {
            if ($v.ID -eq 'E') { continue }
            $p = $schedule | Where-Object { $_.ID -eq $v.ID -and $_.Period -eq $period }
            [pscustomobject]@{ Revenue=([decimal]$p.Sales * [decimal]$v.Probability); NI=([decimal]$p.NI * [decimal]$v.Probability) }
        }
    )
    $scale = ($snpRevenue - [decimal]$a.Sales) * [decimal]$a.NI / [decimal]$a.Sales
    $gap = $snpEarnings - [decimal]$a.NI
    [pscustomobject]@{
        Period=$period; ConsensusRevenue=$snpRevenue; ConsensusNI=$snpEarnings; ConsensusEPS=($snpEarnings / $shares)
        WeightedRevenue=(Sum-Decimal $weighted.Revenue); WeightedNI=(Sum-Decimal $weighted.NI)
        WeightedEPS=((Sum-Decimal $weighted.NI) / $shares); GridRevenue=[decimal]$a.Sales
        GridNI=[decimal]$a.NI; GridEPS=([decimal]$a.NI / $shares)
        NetIncomeGap=$gap; Scale=$scale; CombinedBasisAndMargin=($gap - $scale)
    }
}
$rawRows | Export-Csv -LiteralPath (Join-Path $PSScriptRoot '03-refute-consensus.csv') -NoTypeInformation
$historicalCapital = [decimal]$openingHistorical.Equity + [decimal]$openingHistorical.CurrentIndustrialDebt +
    [decimal]$openingHistorical.LongIndustrialDebt - [decimal]$openingHistorical.IndustrialCash -
    [decimal]$openingHistorical.LiquidSecurities + [decimal]$openingHistorical.MinimumCash
$ttm = [decimal]$openingHistorical.Ebit * (1 - [decimal]$openingHistorical.Tax) /
    (($historicalCapital + [decimal]$openingHistorical.ClosingCapital) / 2)
'Opening September 2025 capital of {0:N3}, September 2026 TTM return {1:P4}' -f $historicalCapital,$ttm

$recoverySummary = foreach ($item in $values) {
    $change = $terminal | Where-Object ID -eq $item.ID
    if ($item.ID -ne 'E') {
        $rows = @($schedule | Where-Object ID -eq $item.ID)
        if ($rows.Count -ne 10) { throw "$($item.ID) period count" }
        [decimal]$discountFactor = 1
        [decimal]$directPV = 0
        foreach ($year in $rows) {
            $assets = [decimal]3 + (Sum-Decimal @($year.WC,$year.PPE,$year.LeasePPE,$year.NetLoans,$year.OtherNet))
            $funding = Sum-Decimal @($year.Debt,$year.Equity)
            if ([math]::Abs([decimal]($assets - $funding)) -gt [decimal]0.000000001) { throw 'Final balance mismatch' }
            $cash = [decimal]$year.NI + [decimal]$year.DA - [decimal]$year.Capex -
                [decimal]$year.WCChange - [decimal]$year.Other + [decimal]$year.Borrow
            if ([math]::Abs($cash - [decimal]$year.Owner) -gt [decimal]0.000000001) { throw 'Annual cash waterfall mismatch' }
            $discountFactor *= 1 + $discountRate
            $directPV += $cash / $discountFactor
        }
        $rNew = if ($item.ID -eq 'D') { $discountRate } else { [decimal]0.135 }
        $requiredInvestment = [decimal]$change.TerminalNOPAT * $growth / $rNew
        if ([math]::Abs($requiredInvestment - [decimal]$change.TerminalInvestment) -gt [decimal]0.000000001) { throw 'Final terminal reinvestment mismatch' }
        $terminalOwner = [decimal]$change.TerminalNI - $requiredInvestment + [decimal]$change.TerminalBorrow
        $terminalPV = $terminalOwner / (($discountRate - $growth) * $discountFactor)
        $value = ($directPV + $terminalPV + [decimal]$change.Excess) / $shares
        if ([math]::Abs([decimal]($value - [decimal]$item.Value)) -gt [decimal]0.000000001) { throw 'Final value mismatch' }
    }
    $p = [decimal]$item.Probability
    $stepCount = if ($p -lt [decimal]0.10) { $p * 100 } else { $p * 20 }
    if ($stepCount -ne [decimal]::Truncate($stepCount)) { throw 'Probability step mismatch' }
    [ordered]@{ name=$item.Name; probability=$p; fair_value=(Round-Value $item.Value) }
}

$probabilities = Sum-Decimal @($recoverySummary | ForEach-Object { $_.probability })
if ([math]::Abs($probabilities - 1) -gt [decimal]0.000000001) { throw 'Probability total mismatch' }
$jsonLines = foreach ($row in $recoverySummary) {
    $name = ConvertTo-Json -InputObject $row.name -Compress
    $probability = $row.probability.ToString('0.00',[cultureinfo]::InvariantCulture)
    $value = $row.fair_value.ToString('0.00',[cultureinfo]::InvariantCulture)
    '  {{"name": {0}, "probability": {1}, "fair_value": {2}}}' -f $name,$probability,$value
}
$json = "[`n" + ($jsonLines -join ",`n") + "`n]"
$parsed = $json | ConvertFrom-Json
if ($parsed.Count -ne $recoverySummary.Count) { throw 'JSON count mismatch' }
for ($i = 0; $i -lt $parsed.Count; $i++) {
    if (($parsed[$i].PSObject.Properties.Name -join ',') -ne 'name,probability,fair_value' -or
        $parsed[$i].name -ne $recoverySummary[$i].name -or
        [decimal]$parsed[$i].probability -ne $recoverySummary[$i].probability -or
        [decimal]$parsed[$i].fair_value -ne $recoverySummary[$i].fair_value) {
        throw "Invalid outcome JSON row $i, parsed $($parsed[$i] | ConvertTo-Json -Compress), expected $($recoverySummary[$i] | ConvertTo-Json -Compress)"
    }
}
$json | Set-Content -LiteralPath (Join-Path $PSScriptRoot '03-refute-outcomes.json') -Encoding UTF8
$fair = Sum-Decimal @($parsed | ForEach-Object { [decimal]$_.probability * [decimal]$_.fair_value })
$old = Sum-Decimal @($model | ForEach-Object { [decimal]$_.Probability * (Round-Value $_.Value) })
'Old printed weighted {0:N4}, final printed weighted {1:N4}, final value {2:N2}, probability {3:N2}' -f $old,$fair,(Round-Value $fair),$probabilities

$columns = 'Period','ConsensusRevenue','ConsensusNI','ConsensusEPS','WeightedRevenue','WeightedNI','WeightedEPS','GridRevenue','GridNI','GridEPS','NetIncomeGap','Scale','CombinedBasisAndMargin'
$rawRows | ForEach-Object {
    $row = $_
    ($columns | ForEach-Object { '{0}={1:N3}' -f $_,$row.$_ }) -join ' | '
}

$statementRows = @(
    '| ID | P | Revenue | EBIT | Net income | D&A | Capex | WC investment | Other investment | Borrowing | Owner cash | PV | Operating capital | Debt | Equity |'
    '|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|'
    foreach ($year in $schedule) {
        '| {0} | {1} | {2:N2} | {3:N2} | {4:N2} | {5:N2} | {6:N2} | {7:N2} | {8:N2} | {9:N2} | {10:N2} | {11:N2} | {12:N2} | {13:N2} | {14:N2} |' -f
            $year.ID,$year.Period,[decimal]$year.Sales,[decimal]$year.EBIT,[decimal]$year.NI,[decimal]$year.DA,
            [decimal]$year.Capex,[decimal]$year.WCChange,[decimal]$year.Other,[decimal]$year.Borrow,[decimal]$year.Owner,
            [decimal]$year.PV,[decimal]$year.Capital,[decimal]$year.Debt,[decimal]$year.Equity
    }
)
$statementRows | Set-Content -LiteralPath (Join-Path $PSScriptRoot '03-refute-revised-schedules.md') -Encoding UTF8

$stageByFinding = [ordered]@{ F1=@('Rebuilt','Guidance'); F2=@('Guidance','Fiscal'); F3=@('Fiscal','Pension'); F10=@('Pension','Value') }
$changeRows = foreach ($finding in $stageByFinding.Keys) {
    $beforeStage, $afterStage = $stageByFinding[$finding]
    foreach ($case in $values | Where-Object ID -ne 'E') {
        [pscustomobject]@{
            Finding=$finding; ID=$case.ID; ProbabilityBefore=$case.OriginalProbability; ProbabilityAfter=$case.OriginalProbability
            ValueBefore=(Round-Value $case.$beforeStage); ValueAfter=(Round-Value $case.$afterStage)
        }
    }
}
$changeRows += foreach ($case in $values | Where-Object { $_.Probability -ne $_.OriginalProbability }) {
    [pscustomobject]@{
        Finding='F11'; ID=$case.ID; ProbabilityBefore=$case.OriginalProbability; ProbabilityAfter=$case.Probability
        ValueBefore=(Round-Value $case.Value); ValueAfter=(Round-Value $case.Value)
    }
}
foreach ($case in $values | Where-Object ID -ne 'E') {
    $lastChange = @($changeRows | Where-Object ID -eq $case.ID)[-1]
    if ($lastChange.ValueAfter -ne (Round-Value $case.Value) -or $lastChange.ProbabilityAfter -ne $case.Probability) { throw 'Final change log mismatch' }
}
$changeRows | Export-Csv -LiteralPath (Join-Path $PSScriptRoot '03-refute-change-log.csv') -NoTypeInformation
$json
