$ErrorActionPreference = 'Stop'

# MarketScreener KURA Forecast Income Statement, December 20, 2026 snapshot.
# Amounts in USD millions. Net income divided by the run's diluted shares.
$shares = [decimal]95.244949
$stubDays = [decimal]12
$quarterDays = [decimal]92
$leapYearDays = [decimal]366
$consensusInput = @{
    Q426 = @{ Revenue=31.61; Income=-76.32 }
    FY27 = @{ Revenue=202.4; Income=-249.3 }
    Q427 = @{ Revenue=49.49; Income=-67.09 }
    FY28 = @{ Revenue=280.1; Income=-181.8 }
}
# F's recovery uses, before interest and separate milestone cash. Estimate F's
# pre-filing accruals for the diagnostic with C's downside sales, SBC and
# booked collaboration, and D's interest on the same $50m period-one advance.
$defaultCashUses = @(231.0,216.0)
$defaultSalesAndSbcProxy = 'C'
$defaultInterestProxy = 'D'
$changedBy = @{ A='F1'; D='F1' }
$changed = @('A', 'D')

function Read-RunCsv($file) { Import-Csv -LiteralPath (Join-Path $PSScriptRoot $file) }
function Write-RunTable($file, $contents) { $contents | Set-Content -LiteralPath (Join-Path $PSScriptRoot $file) -Encoding UTF8 }
function Get-Money($value) { ([decimal]$value).ToString('0.00',[Globalization.CultureInfo]::InvariantCulture) }
function Get-Millions($value) { ([decimal]$value).ToString('0.0',[Globalization.CultureInfo]::InvariantCulture) }
function Get-Cents($value) { [math]::Round([decimal]$value, 2, [MidpointRounding]::AwayFromZero) }

$before = @{}
Read-RunCsv '02-model-valuations.csv' | ForEach-Object { $before[$_.ID] = $_ }
$after = @(Read-RunCsv '03-refute-corrected-valuations.csv')
$rows = @(Read-RunCsv '03-refute-corrected-schedule.csv')
$terminal = @(Read-RunCsv '03-refute-corrected-terminal.csv')
$recovery = Read-RunCsv '03-refute-corrected-recovery.csv'
$independent = @(Read-RunCsv '03-refute-independent.csv')
$outcomes = @('| ID | Name | Probability | Per-share value |','|---|---|---:|---:|')
$sensitivities = @('| ID | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at the peak margin |','|---|---:|---:|---:|---:|')
$log = @('| Finding | ID | Probability before -> after | Value before -> after |','|---|---|---:|---:|')
$workings = @('| Outcome | Modeled value | Your recomputed value |','|---|---:|---:|')
$sizes = @('| ID | Independent P5 | Independent P10 | Research P5 and P10 |','|---|---:|---:|---:|')
$targets = @{ A=@(520,850); B=@(110,130); C=@(45,25); D=@(150,360); E=@(100,30); G=@(10,5); H=@(75,100) }
$json = [System.Collections.Generic.List[string]]::new()
$probability = [decimal]0
$weighted = [decimal]0
$weightedExact = [decimal]0
$weightedBefore = [decimal]0
$weightedBeforeExact = [decimal]0
$maxSizeDifference = [decimal]0

foreach ($outcome in $after) {
    $id = $outcome.ID
    $original = $before[$id]
    $rebuilt = $independent | Where-Object ID -eq $id
    $prob = [decimal]$outcome.Probability
    $oldProb = [decimal]$original.Probability
    $oldPrice = Get-Cents $original.Price
    $price = Get-Cents $outcome.Price
    $probability += $prob
    $weighted += $prob*$price
    $weightedExact += $prob*[decimal]$outcome.Price
    $weightedBefore += $oldProb*$oldPrice
    $weightedBeforeExact += $oldProb*[decimal]$original.Price
    $outcomes += '| {0} | {1} | {2} | ${3} |' -f $id,$outcome.Name,$outcome.Probability,(Get-Money $price)
    $json.Add(('  {{"name": "{0}", "probability": {1}, "fair_value": {2}}}' -f $outcome.Name,$outcome.Probability,(Get-Money $price)))
    $workings += '| {0} | ${1} | ${2} |' -f $id,(Get-Money $oldPrice),(Get-Money $rebuilt.PerShare)
    if ($id -ne 'F') {
        $targetsForCase = $targets[$id]
        $sizes += '| {0} | {1} | {2} | {3} / {4} |' -f $id,(Get-Millions $rebuilt.P5),(Get-Millions $rebuilt.P10),$targetsForCase[0],$targetsForCase[1]
        $maxSizeDifference = [math]::Max($maxSizeDifference,[math]::Max([decimal][math]::Abs([double]$rebuilt.Gap5),[decimal][math]::Abs([double]$rebuilt.Gap10)))
    }
    if ($prob -ne $oldProb -or $outcome.Price -ne $original.Price) {
        if (-not $changedBy.ContainsKey($id)) { throw "Missing finding for $id." }
        $log += '| {0} | {1} | {2} -> {3} | ${4} -> ${5} |' -f $changedBy[$id],$id,$original.Probability,$outcome.Probability,(Get-Money $oldPrice),(Get-Money $price)
        $sensitivities += '| {0} | ${1} | ${2} | ${3} | ${4}, P{5} |' -f $id,(Get-Money $outcome.Lower),(Get-Money $outcome.Upper),(Get-Money $outcome.NoNewDebt),(Get-Money $outcome.Peak),$outcome.PeakPeriod
    }
    if ($id -eq 'F') { $recalculated = [decimal]$recovery.Price }
    else {
        $tail = $terminal | Where-Object ID -eq $id
        $caseRows = $rows | Where-Object ID -eq $id
        $explicitPv = [decimal]0
        foreach ($row in $caseRows) {
            if ([math]::Abs([double]$row.BalanceGap) -gt 0.000001) { throw "Unbalanced $id period $($row.Period)." }
            $explicitPv += [decimal]$row.PV
        }
        $recalculated = [math]::Max([decimal]0, $explicitPv+[decimal]$tail.PVTerminal+[decimal]$tail.Excess)/$shares
    }
    if ((Get-Cents $recalculated) -ne $price) { throw "Cash schedule does not reconcile for $id." }
}
if ($probability -ne 1 -or (Get-Cents $weighted) -ne (Get-Cents $weightedExact)) { throw 'Displayed weighted value does not reconcile.' }
if ($maxSizeDifference -gt 0.25) { throw 'Independent revenue misses research by over 25 percent.' }
$jsonString = "[`n" + ($json -join ",`n") + "`n]"
$jsonCheck = $jsonString | ConvertFrom-Json
$jsonWeighted = ($jsonCheck | ForEach-Object { [decimal]$_.probability * [decimal]$_.fair_value } | Measure-Object -Sum).Sum
if ((Get-Cents $jsonWeighted) -ne (Get-Cents $weighted)) { throw 'JSON does not reconcile.' }

$consensus = @('| Period | Series | Revenue | Net income | EPS |','|---|---|---:|---:|---:|')
for ($period=1; $period -le 2; $period++) {
    $items = $rows | Where-Object { [int]$_.Period -eq $period }
    $defaultSales = $items | Where-Object ID -eq $defaultSalesAndSbcProxy
    $defaultDebt = $items | Where-Object ID -eq $defaultInterestProxy
    $diagnosticF = @{ AccrualRevenue=[decimal]$defaultSales.AccrualRevenue; NetIncome= -[decimal]$defaultCashUses[$period-1]+[decimal]$defaultSales.CollaborationRelease-[decimal]$defaultSales.SBC-[decimal]$defaultDebt.Interest }
    $likely = $items | Where-Object ID -eq 'A'
    $modelRevenue = [decimal]0
    $modelIncome = [decimal]0
    $consensusMetrics = @{}
    foreach ($metric in @('Revenue','Income')) {
        if ($period -eq 1) { $consensusMetrics[$metric] = [decimal]$consensusInput.FY27[$metric]+$stubDays/$quarterDays*([decimal]$consensusInput.Q426[$metric]-[decimal]$consensusInput.Q427[$metric]) }
        else { $consensusMetrics[$metric] = $stubDays/$quarterDays*[decimal]$consensusInput.Q427[$metric]+($leapYearDays-$stubDays)/$leapYearDays*[decimal]$consensusInput.FY28[$metric] }
    }
    foreach ($outcome in $after) {
        $item = if ($outcome.ID -eq 'F') { $diagnosticF } else { $items | Where-Object ID -eq $outcome.ID }
        $modelRevenue += [decimal]$outcome.Probability*[decimal]$item.AccrualRevenue
        $modelIncome += [decimal]$outcome.Probability*[decimal]$item.NetIncome
    }
    $series = @(
        @{ Name='Consensus rebased'; Revenue=$consensusMetrics.Revenue; Income=$consensusMetrics.Income }
        @{ Name='Weighted model'; Revenue=$modelRevenue; Income=$modelIncome }
        @{ Name='A, most likely'; Revenue=$likely.AccrualRevenue; Income=$likely.NetIncome }
    )
    foreach ($item in $series) { $consensus += '| P{0} | {1} | {2} | {3} | {4} |' -f $period,$item.Name,(Get-Millions $item.Revenue),(Get-Millions $item.Income),(Get-Money ([decimal]$item.Income/$shares)) }
}

$changedSchedules = @()
foreach ($id in $changed) {
    $changedSchedules += '', ('### {0}. {1}' -f $id,$before[$id].Name), '', '| Period | Revenue | Operating EBIT | Net income | Net investment | Net borrowing | Owner cash | PV |', '|---|---:|---:|---:|---:|---:|---:|---:|'
    foreach ($row in $rows | Where-Object ID -eq $id) {
        $columns = @($row.AccrualRevenue,$row.OperatingEBIT,$row.NetIncome,$row.NetInvestment,$row.NetBorrowing,$row.OwnerCash,$row.PV)
        $changedSchedules += '| {0} | {1} |' -f $row.Period,(($columns | ForEach-Object { Get-Millions $_ }) -join ' | ')
    }
}
$changedSchedules += '', '| ID | Explicit PV | Terminal revenue | Terminal EBIT | NOPAT | Terminal net income | Terminal net investment | Terminal net borrowing | Terminal owner cash | Terminal PV |', '|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|'
foreach ($tail in $terminal | Where-Object ID -in $changed) {
    $columns = @($tail.PVExplicit,$tail.TerminalRevenue,$tail.TerminalEBIT,$tail.NOPAT,$tail.TerminalNetIncome,$tail.TerminalInvestment,$tail.TerminalBorrowing,$tail.TerminalOwnerCash,$tail.PVTerminal)
    $changedSchedules += '| {0} | {1} |' -f $tail.ID,(($columns | ForEach-Object { Get-Millions $_ }) -join ' | ')
}

Write-RunTable '03-refute-workings.md' ($workings + '' + $sizes)
Write-RunTable '03-refute-revised-schedules.md' $changedSchedules
Write-RunTable '03-refute-consensus.md' $consensus
Write-RunTable '03-refute-outcomes.md' ($sensitivities + '' + $log + '' + ('**Weighted fair value ${0} per share.**' -f (Get-Money (Get-Cents $weighted))) + '' + $outcomes + '' + '```json' + $jsonString + '```')
[pscustomobject]@{ Probability=$probability; PrintedWeighted=$weighted; UnroundedWeighted=$weightedExact; BeforePrinted=$weightedBefore; BeforeUnrounded=$weightedBeforeExact; SignedEffect=$weightedExact-$weightedBeforeExact; MaxIndependentSizeDeviation=$maxSizeDifference } | Format-List
$workings
$sizes
$consensus
$changedSchedules
$sensitivities
$log
$outcomes
$jsonString
